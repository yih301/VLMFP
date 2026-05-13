import os
import json
from glob import glob

# Change this to your main folder path

BASE_DIR = "experiments/maze/assembly/gpt4-old-top1-trans1_seq_rowcolumn_dir_eva5" #main result

total_score = 0
count = 0
first_solve_count = 0
converged = {1: 0, 2:0, 3:0, 4:0, 'No':0}
runtime = 0
# Find all seed_* folders
seed_folders = glob(os.path.join(BASE_DIR, "seed_*"))

for i, seed_folder in enumerate(seed_folders):
    if int(seed_folder.split('_')[-1]) <= 14:
        json_path = os.path.join(seed_folder, "summary_logs.json")
        if not os.path.exists(json_path):
            print(f"⚠️ No summary_logs.json in {seed_folder}")
            continue
        
        with open(json_path, "r") as f:
            data = json.load(f)
        
        # 1. Get score
        score = data.get("summary_metrics", {}).get("correct_tasks_score")
        first_solve = data.get("summary_metrics", {}).get("first_solve")
        round = data.get("summary_metrics", {}).get("round")
        vlm_numcall = data.get("summary_metrics", {}).get("vlm_numcall")
        domain = data.get("cfg", {}).get("target_domain_name")

        if score is not None:
            total_score += score
            count += 1
        if first_solve is True:
            first_solve_count += 1
        if score == 1:
            converged[round] += 1
        else:
            if round == 4:
                converged['No'] += 1
        
        # 2. Save problem.txt
        problem_candidates = data.get("task_0_problem_translation_candidates", [])
        if problem_candidates:
            problem_path = os.path.join(seed_folder, "problem.txt")
            with open(problem_path, "w") as f:
                f.write(problem_candidates)
        
        # 3. Save domain.txt
        best_domain = data.get("best_gen_domain_pddl")
        if best_domain:
            domain_path = os.path.join(seed_folder, "domain.txt")
            with open(domain_path, "w") as f:
                f.write(best_domain)

# Print average score
if count > 0:
    avg_score = total_score / count
    avg_first_solve = first_solve_count / count
    print(f"Average correct_tasks_score: {avg_score:.4f}")
    print(f"Average first_solve_num: {avg_first_solve:.4f}")
    problem_path = os.path.join(BASE_DIR, "avg_score.txt")
    with open(problem_path, "w") as f:
        f.write('average score: ' +str(avg_score)+ 'average first solve: ' +str(avg_first_solve)+ ' total num: '+str(count))
else:
    print("No scores found.")

print(count)
print(converged)
print(runtime/count)