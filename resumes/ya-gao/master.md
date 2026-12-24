# Ya Gao

[ya.gao@aalto.fi](mailto:ya.gao@aalto.fi) | +86 15156878861 | [Website](https://yagao403.github.io/yagao.github.io/) | [GitHub](https://github.com/yagao403) | [LinkedIn](https://www.linkedin.com/in/ya-gao-460361191/) | [Google Scholar](https://scholar.google.com/citations?user=eGEs1ykAAAAJ&hl=en)

**Research Focus:** LLM post-training (SFT, RL, distillation), reasoning & tool use, long-context and long-horizon agentic systems, continual knowledge adaptation

**Experience:** 8B–70B model post-training; synthetic data, agent rollouts, and training/evaluation pipelines

**Internship Availability:** Flexible start date throughout 2027.

## Education

### Aalto University — Finland

**PhD, Doctoral Programme in Science** | May 2023 – Present

Advisor: [Prof. Pekka Marttinen](https://users.ics.aalto.fi/~pemartti/)  
Expected graduation: Dec 2027 – Mar 2028

### Aalto University — Finland

**MSc, Machine Learning, Data Science and Artificial Intelligence, with Honours** | Sep 2020 – Dec 2022

GPA: 4.8/5.0

### Sichuan University — China

**BEng, Computer Science** | Sep 2016 – Jun 2020

## Research Experience

### Doctoral Researcher, Aalto University

**Machine Learning for Health (ML4H) Group** | Espoo, Finland | May 2023 – Present

Selected LLM projects, including industry collaborations with System 2 AI:

#### Training LLM Agents for Multi-Step Tool Use

*TMLR; J2C certification for NeurIPS 2026*

- Led post-training of a **Llama-3.1-70B multi-task agent**, introducing the first context-distillation framework for interactive LLM-agent training, with **on-policy corrective distillation**. Constructed high-quality hint-conditioned teacher trajectories and developed a multi-round training pipeline that rolls out the current agent, automatically localizes failure states, generates targeted corrective skills, and distills improved behavior back into the model.
- Built a custom agent stack with **sandboxed Python/tool execution and asynchronous multi-process rollouts**. Achieved **97.9% ToolQA / 90.3% OfficeBench**, outperforming GPT-4o, with generalization to unseen task templates, zero-shot transfer to held-out domains, and **3–4× faster inference**.

#### On-Policy Distillation for Multi-Step LLM Agents

*ICLR 2027*

- Conducted a controlled study of **on-policy distillation for multi-step agents**, examining whether student- or teacher-generated interaction histories, current-action token prefixes, or both provide more effective training contexts. Systematically varied source pairing, mixture proportions, and training schedules.
- Built an **iterative self-distillation pipeline** with on-policy student rollouts, cached teacher trajectories, and data refresh after each training round. Implemented **token-level forward/reverse KL objectives** and LoRA training for **Qwen3-8B/14B and Ministral-3-14B**.
- Ran matched-budget comparisons on **ToolQA, OfficeBench, ALFWorld, and WebShop**, with trajectory diagnostics and error-recovery tests. Found that student histories paired with teacher-generated action prefixes generally perform best among standalone configurations, while fully on-policy data can contribute useful supervision in mixtures and later training stages.

#### LLMs Knowledge Editing & Internalization in LLMs

*EMNLP 2026 (Oral)*

- Developed a **self-/context-distillation framework for knowledge editing** in **Qwen3-32B and Llama-3.1-70B**, training models to continuously internalize new knowledge and downstream reasoning behavior through automatically generated multi-hop tasks that require updated knowledge as an intermediate step in reasoning rather than as a direct memorization target.
- Built an **end-to-end data, inference, and post-training stack**, including synthetic task generation, teacher sampling, KL distillation, and a custom asynchronous **vLLM backend** supporting serialized chat messages and concurrent generation. Achieved state-of-the-art knowledge portability across **FictBio, MQuAKE-CF, and ReCoE**, with strong retention under sequential knowledge updates. Analyzed knowledge internalization dynamics and effects of supervision modes in reasoning models.

#### RL for Long-Context Reasoning

*Under review*

- Designed **verifier-based process rewards for long-context reasoning**, teaching models to select, revise, and combine evidence. Integrated **action-level credit assignment into GRPO**, using a frozen verifier and assigning rewards to the corresponding action spans.
- Constructed **2K cold-start SFT trajectories** and a **9K-example RL dataset** with **8K–64K-token contexts**. Built data quality controls covering difficulty-based filtering, removal of single-evidence shortcuts, and plausible distractor generation.
- Built an **SFT → online GRPO → evaluation pipeline** using **verl** for RL and **vLLM** for inference; trained **Llama-3.1-8B, Qwen2.5-14B, and Qwen3-30B-A3B** and evaluated up to **128K tokens**. Achieved state-of-the-art performance on **LongBench v2, LongReason, HELMET and RULER**.

#### LLMs for Healthcare

Collaborations with Helsinki University Hospital:

- **Medical assistant: Retrieval-Augmented Generation for Clinical Guideline Auditing:** Built a Finnish clinical-guideline auditing agent using **LangGraph**, hybrid retrieval, multilingual reranking, and claim-level evidence verification.
- **Query-guided self-supervised nursing-note summarization:** Developed a self-supervised method that uses downstream-task performance to optimize summary generation without reference summaries. Validated on public and real hospital data, enabling small models to match GPT-4 on nursing-note summarization. *ML4H 2024.*
- **LLMs for digital phenotyping:** Benchmarked Llama, Gemma, Qwen, and Mistral on longitudinal mobile-sensing and behavioral data for predicting changes in depression severity. *npj Digital Medicine, 2026.*

## Additional Experience

### Research Intern, Aalto University

**Machine Learning for Health (ML4H) Group** | Espoo, Finland | Oct 2021 – Sep 2022

Developed contextualized heterogeneous graph models for adverse drug event detection, augmenting pretrained representations with UMLS medical knowledge and achieving state-of-the-art benchmark performance.

**Earlier roles:** Startup Co-Founder, Artificial Intelligence for Natural Insights (2019) | Summer Intern, iFLYTEK (2018) | Research Assistant, Tsinghua University (2017)

## Publications

- **Ya Gao**, Zhengtao Zou, Pekka Marttinen. “Beyond On-Policy vs. Off-Policy: At What Level Should LLM Agent Distillation Follow the Student?” *ICLR 2027.*
- **Ya Gao**, Kalle Kujanpää, Pekka Marttinen, Harri Valpola, Alexander Ilin. “Edit Knowledge, Not Just Facts via Multi-Step Reasoning over Background Stories.” *EMNLP 2026 (Oral).*
- **Ya Gao**, Pekka Marttinen. “Evidence-State Rewards for Long-Context Reasoning.” *Under review, 2026.*
- Zhengtao Zou, **Ya Gao**, Jiarui Guan, Bin Li, Pekka Marttinen. “Adaptive Residual-Update Steering for Low-Overhead Hallucination Mitigation in Large Vision Language Models.” *ICML 2026.*
- Minttu Alakuijala\*, **Ya Gao**\*, Georgy Ananov, Samuel Kaski, Pekka Marttinen, Alexander Ilin, Harri Valpola. “Memento No More: Coaching AI Agents to Master Multiple Tasks via Hints Internalization.” *TMLR and Journal-to-Conference Track @ NeurIPS 2026.*
- Yunhao Yuan\*, **Ya Gao**\*, Hans Moen, Erkki Isometsä, Pekka Marttinen, Talayeh Aledavood. “Digital Phenotyping with Large Language Models to Detect Depressive State Changes in Patients.” *npj Digital Medicine, 2026.*
- **Ya Gao**, Hans Moen, Saila Koivusalo, Miika Koskinen, Pekka Marttinen. “Query-Guided Self-Supervised Summarization of Nursing Notes.” *ML4H 2024.*
- **Ya Gao**\*, Shaoxiong Ji\*, Pekka Marttinen. “Knowledge-augmented Graph Neural Networks with Concept-aware Attention for Adverse Drug Event Detection”. In *COLING 2024.*
- **Ya Gao**, Shaoxiong Ji, Tongxuan Zhang, Prayag Tiwari, Pekka Marttinen. “Contextualized graph embeddings for adverse drug event detection”. In *ECML-PKDD 2022.*

\*Equal contribution.

## Technical Skills

- **LLM Post-training:** SFT, GRPO/RLVR, distillation, preference learning, LoRA; process reward design, synthetic-data generation, knowledge editing, agent training
- **LLM Systems & Frameworks:** PyTorch, JAX, Hugging Face Transformers/Datasets/Accelerate/TRL, verl, vLLM, Weights & Biases; asynchronous rollouts/serving, multi-GPU training and inference
- **Models:** Qwen3/Qwen2.5, Llama 3.1, Mistral, Gemma; dense and MoE architectures
- **Programming & Infrastructure:** Python, C/C++, SQL, Bash; SLURM, Docker, Git, AWS, Google Cloud
- **Languages:** English (C1), Mandarin Chinese (native)

## Service & Awards

- **Research Mentoring:** Co-advised MSc thesis of Zhengtao Zou (ICML 2026) and BSc thesis of Jeheon Kim.
- **Teaching:** Teaching Assistant for Machine Learning (2023–2026); Seminar on LLMs (2024–2025).
- **Award:** Facultys Teaching Assistants of the Year Award, 2023; Honours Program in Computer Science, 2022; International Talent Program, 2021; Deans List Scholarships, 2021; Aalto University Scholarship 100% tuition waiver, 2020.
