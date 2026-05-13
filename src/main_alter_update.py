# Copyright (c) 2024-present, Royal Bank of Canada.
# All rights reserved.
#
# This source code is licensed under the license found in the
# LICENSE file in the root directory of this source tree.
#
import logging
logging.disable(logging.CRITICAL)
import os
import numpy as np
import random
from absl import app
from ml_collections.config_dict import ConfigDict
from ml_collections import config_flags
import uuid
import logging
from gpt_client import GPTClient, GPTConfig
from domains import Domain, PDDLEnv
from planning import PlanningStrategy, \
    evaluate_all_tasks, generate_one_domain_file, rate_and_update_files
import coloredlogs
import json
import prompts

from problem_domain_translation import generate_exact_n_problem_translation_candidates

_CONFIG = config_flags.DEFINE_config_dict(
    'cfg',
    ConfigDict(dict(
        run_id=str(uuid.uuid4())[:8],
        debug=False,
        data_path='./data/domains/',
        exp_path='./experiments',
        log_prefix="test",
        seed=42,
        gpt_args=dict(
            api_key="your-openai-api-key",
            model_name='gpt-4o-2024-08-06',
            multimodal=True
        ),
        env_args=dict(
            fd_py_path='/path/to/downward/fast-downward.py',
            fd_search_time_limit=300,
            val_bin_path='/path/to/VAL/build/linux64/Release/bin/Validate',
        ),
        planning_strategy_args=dict(
            turns=4,  # How many turns to use for the conversation with LLM
            best_of_n=1,  # How many samples to generate from LLM and choose the best one
            vlm_path='path/to/your/vlm_config.yaml',
            multimodal=True,
            sequence=True
        ),
        problem_translation_args=dict(
            active=True,  # Whether to generate problem translation candidates, or use the target problem
            n_candidates=5,  # Number of candidates to generate
            one_domain_per_candidate=True,
            logprob_selection=False,
            # Whether to use logprob for selecting the best candidate among logprob_candidates candidates
            logprob_candidates=0,
            add_domain_proposal=False,  # Whether to add a domain proposal before the problem translation candidates
            vlm_path='path/to/your/vlm_config.yaml',
        ),
        first_task_index=0,
        max_tasks=20,  # Maximum number of tasks to evaluate
        context_domain_name='maze', # This is strict, all the prompts are based on a simple maze example
        target_domain_name='frozenlake',
        exp_flags=dict(
        ),
    ))
)


def run(cfg):
    logging.getLogger().handlers.clear()
    coloredlogs.install(level="INFO")
    logging.info(f"Running with config: {cfg.to_dict()}")
    assert cfg.context_domain_name != cfg.target_domain_name, "Context and target domains must be different."
    _seed_all(cfg.seed)
    run_exp_dir = os.path.join(cfg.exp_path, f"{cfg.log_prefix}/seed_{cfg.seed}")
    os.makedirs(run_exp_dir, exist_ok=True)
    summary_log_path = os.path.join(run_exp_dir, "summary_logs.json")
    if os.path.exists(summary_log_path):
        logging.warning(
            f"Summary log path already exists: {summary_log_path}, either delete it or change the prefix or seed"
        )
        exit(0)

    gpt_client = GPTClient(GPTConfig(**cfg.gpt_args))

    context_domain = Domain(cfg.data_path, cfg.context_domain_name, vlm_path = cfg.problem_translation_args.vlm_path)
    target_domain = Domain(cfg.data_path, cfg.target_domain_name, vlm_path = cfg.problem_translation_args.vlm_path)
    # initialize a pddl env, can search/validate plan
    pddl_env = PDDLEnv(**cfg.env_args)
    planning_strategy = PlanningStrategy(**cfg.planning_strategy_args)
    first_task_index = cfg.first_task_index

    # generate valid problem +domain pddl
    valid = False
    count = 0
    planning_evaluator = None
    while not valid:
        problem_translation_candidates = generate_exact_n_problem_translation_candidates(
            n_candidates=cfg.problem_translation_args.n_candidates,
            gpt_client=gpt_client,
            context_domain=context_domain,
            target_domain=target_domain,
            task_index=first_task_index,
            logprob_selection=cfg.problem_translation_args.logprob_selection,
            logprob_candidates=cfg.problem_translation_args.logprob_candidates,
            add_domain_proposal=cfg.problem_translation_args.add_domain_proposal,
            one_domain_per_candidate=cfg.problem_translation_args.one_domain_per_candidate,
            multimodal=cfg.planning_strategy_args.multimodal,
            sequence=cfg.planning_strategy_args.sequence,
            exp_flags=cfg.exp_flags
        )
        print(problem_translation_candidates[0])
        logging.info(f"Generated {len(problem_translation_candidates)} problem translation candidates.")
        
        valid, conv_id, new_domain_pddl, gpt_output, planning_evaluator = generate_one_domain_file(
            problem_translation_candidates=problem_translation_candidates,
            context_domain=context_domain,
            target_domain=target_domain,
            gpt_client=gpt_client,
            pddl_env=pddl_env,
            planning_strategy=planning_strategy,
            task_index=first_task_index,
            exp_flags=cfg.exp_flags,
            planning_evaluator=planning_evaluator
        )
        print(new_domain_pddl)
        count += 1
        if count > 5:
            break

    # rate and update the generated files
    best_generated_problem_pddl, best_generated_pddl, first_solve, step, vlm_runtime, vlm_numcall = rate_and_update_files(
        planning_strategy=planning_strategy, 
        pddl_env=pddl_env, 
        target_domain=target_domain,
        task_index=first_task_index,
        conv_id=conv_id,
        gpt_client=gpt_client,
        target_gen_problem_pddl=problem_translation_candidates[0],
        target_gen_domain_pddl=gpt_output, 
        exp_flags=cfg.exp_flags,
        run_exp_dir=run_exp_dir,
        planning_evaluator=planning_evaluator)
    
    print('found best domain and problem file')

    target_problem_list = [target_domain.get_task_pddl(cfg.first_task_index)]
    other_task_nls = [target_domain.get_task_nl(cfg.first_task_index)]
    other_task_templates = [target_domain.get_task_template(cfg.first_task_index)]
    other_task_image_paths = [target_domain.get_task_image(cfg.first_task_index)]
    other_task_images = [prompts.encode_image(target_domain.get_task_image(cfg.first_task_index))]
    gen_problem_list = [best_generated_problem_pddl]

    
    correct_tasks_frac, _ = evaluate_all_tasks(
        pddl_env=pddl_env,
        target_domain_pddl=target_domain.get_domain_pddl(),
        target_domain_problem_pddls=target_problem_list,
        target_gen_domain_pddl=best_generated_pddl,
        target_gen_problem_pddls=gen_problem_list,
        other_task_image_paths=other_task_image_paths,
        vlm_path = cfg.planning_strategy_args.vlm_path,
        multimodal = cfg.planning_strategy_args.multimodal,
        sequence = cfg.planning_strategy_args.sequence,
        exp_flags=cfg.exp_flags,
    )

    # Save and log the results
    summary_metrics = {
        'correct_tasks_score': correct_tasks_frac,
        'first_solve': first_solve,
        'round': step,
        'vlm_runtime': vlm_runtime,
        'vlm_numcall': vlm_numcall,
        'used_prompt_tokens': gpt_client.used_prompt_tokens,
        'used_completion_tokens': gpt_client.used_completion_tokens,
        'cost_dollars': gpt_client.get_cost(),
    }

    gen_problem_list = []
    
    gpt_client.save_chats(save_dir=os.path.join(run_exp_dir, "chats"))
    file_logger = get_file_logger(os.path.join(run_exp_dir, f"run.log"))
    # Save aux as file
    summary_log_dict = {
        # 'aux': aux,
        'cfg': cfg.to_dict(),
        'summary_metrics': summary_metrics,
        'gen_problem_list': gen_problem_list,
        'task_0_problem_translation_candidates': best_generated_problem_pddl,
        'best_gen_domain_pddl': best_generated_pddl,

    }
    with open(summary_log_path, 'w') as f:
        json.dump(summary_log_dict, f, indent=2)
    file_logger.info(f"Used tokens: {gpt_client.used_tokens}")


def main(_):
    cfg = _CONFIG.value
    run(cfg)


def get_file_logger(log_path):
    logger = logging.getLogger()
    logger.setLevel(logging.INFO)
    fh = logging.FileHandler(log_path)
    fh.setLevel(logging.INFO)
    logger.addHandler(fh)
    return logger


def _seed_all(seed):
    """Sets the random seed"""
    np.random.seed(seed)
    random.seed(seed)


if __name__ == '__main__':
    app.run(main)
