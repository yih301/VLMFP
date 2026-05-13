# Simulation to Rules: A Dual-VLM Framework for Formal Visual Planning

Published as a conference [paper](https://arxiv.org/pdf/2510.03182) at ICLR 2026.

This repository contains the code for **Simulation to Rules (VLMFP)**, a dual-VLM framework that generates both PDDL domain and problem files from visual inputs for long-horizon planning. VLMFP combines:
- **SimVLM** for scene understanding and action simulation.
- **GenVLM** for PDDL generation and iterative refinement aligned with simulated outcomes.

Project page: https://sites.google.com/view/vlmfp


## Setup Environment
1. Install the python requirements via 
```bash
conda create -n vlmfp python=3.9
conda activate vlmfp
pip install -r requirements.txt
```

2. Download the following external libraries:

* [VAL](https://github.com/KCL-Planning/VAL)
* [Fast Downward 22.06.1](https://github.com/aibasel/downward/releases/tag/release-22.06.1)
* [LlamaFactory] (https://github.com/hiyouga/LLaMA-Factory) and install packages required.


## Finetuning SimVLM
We now provide the dataset for [Assembly](https://drive.google.com/drive/folders/16dh3Yanx5ElLscHAufgLlTi4tHo1xBMe?usp=sharing) domain as a reference of the dataset template and contents. We will open source datasets for other domains soon. 

Put the `assembly_100k.json` and unzipped assembly dataset under `dataset/gridlike_text_sequence/`.

Follow the LlamaFactory guideline of using dataset for training (add this block:
```json
"assembly_100k": {
    "file_name": "dataset/gridlike_text_sequence/assembly_100k.json",
    "formatting": "sharegpt",
    "columns": {
      "messages": "conversations",
      "images": "images"
    },
    "tags": {
      "role_tag": "from",
      "content_tag": "value",
      "user_tag": "human",
      "assistant_tag": "gpt"
    }
  },
```
to `dataset_info.json`). We provide the script used to train the SimVLM as `qwen2vl_full_sft.yaml`

## Run VLMFP

The example run script is in `test_generate.sh` and `test_evaluate.sh`. The codebase is adapted based on [llm-pddl-planning](https://github.com/BorealisAI/llm-pddl-planning)

1. Configure these variables in `test_generate.sh` and `test_evaluate.sh`:
   - `FD_PY_PATH`: path to your Fast Downward Python entry file.
   - `VAL_BIN_PATH`: path to the VAL binary.
   - `OPENAI_API_KEY`: your API key (for the GenVLM call).
   - `MODEL_NAME`: model name used for generation (e.g., `gpt-4o-2024-08-06`).

2. When you have finished fine-tuning the SimVLM, include `vlm_path` in `src/main_alter_update.py` and `check_evaluation.py`. For example, `vlm_path='qwen7b_full_eval.yaml',`

3. Run:

```bash
bash test_generate.sh
```
to run `main_alter_update.py` to generate problem and domain PDDLs for given instances.

4. Run:

```bash
bash experiments/collect_result.py
```
to extract generated PDDL files, which will be used for further evaluation. Remember to update `BASE_DIR` for different result folders.

5. Run:

```bash
bash test_evaluate.sh
```
to run `check_evaluation.py` to base on generated PDDL files to generate plans for unseen instances.

## Method Overview

Given a **domain description** and a **problem image**, VLMFP:
1. Uses **SimVLM** to describe the scene and simulate action outcomes.
2. Uses **GenVLM** to generate PDDL problem and domain files.
3. Aligns symbolic execution outcomes with SimVLM simulations, iteratively refining PDDL.
4. Solves the resulting PDDL with a classical planner.

## Citation

If you find this work useful, please cite:

```bibtex
@article{hao2025simulation,
  title={Simulation to Rules: A Dual-VLM Framework for Formal Visual Planning},
  author={Hao, Yilun and Chen, Yongchao and Fan, Chuchu and Zhang, Yang},
  journal={arXiv preprint arXiv:2510.03182},
  year={2025}
}
```
