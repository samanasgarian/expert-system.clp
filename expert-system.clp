;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; 1) Templates 
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(deftemplate user
   (slot python)
   (slot math)
   (slot statistics)
   (slot linear-algebra)
   (slot calculus)
   (slot programming-exp)
   (slot interest-cv)
   (slot interest-nlp)
   (slot interest-robotics)
   (slot interest-data)
   (slot interest-rl)
   (slot interest-generative)
   (slot interest-mlops)
   (slot interest-research)
   (slot interest-industry)
   (slot ai-basics)
   (slot ml-knowledge)
   (slot dl-knowledge)
   (slot time-low)
   (slot budget-low)
   (slot english-level)
   (slot education-level)
   (slot goal-job)
   (slot goal-research)
   (slot goal-startup)
   (slot has-gpu)
)

(deftemplate recommendation
   (slot category)
   (slot priority)
   (slot message)
)

(deftemplate skill-level
   (slot area)
   (slot level)
)


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; 2) Global Variables
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(defglobal ?*rule-count* = 0)


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; 3) Helper Functions
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(deffunction ask (?q)
   (printout t ?q " (yes/no): ")
   (bind ?a (read))
   (while (and (neq ?a yes) (neq ?a no)) do
        (printout t "Please enter only yes or no: ")
        (bind ?a (read))
   )
   ?a
)

(deffunction ask-level (?q)
   (printout t ?q " (none/basic/intermediate/advanced): ")
   (bind ?a (read))
   (while (and (neq ?a none) (neq ?a basic) (neq ?a intermediate) (neq ?a advanced)) do
        (printout t "Please enter: none, basic, intermediate, or advanced: ")
        (bind ?a (read))
   )
   ?a
)

(deffunction print-separator ()
   (printout t "================================================" crlf)
)

(deffunction print-header (?title)
   (print-separator)
   (printout t "  " ?title crlf)
   (print-separator)
)


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; 4) Start Rule 
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(defrule start-system
   (declare (salience 100))
   =>
   (print-header "AI LEARNING PATH EXPERT SYSTEM v2.0")
   (printout t crlf "Please answer the following questions:" crlf crlf)
   
   ;; Programming Skills
   (printout t "--- Programming Skills ---" crlf)
   (bind ?python     (ask "Do you know Python?"))
   (bind ?prog-exp   (ask "Do you have programming experience (any language)?"))
   
   ;; Math Skills
   (printout t crlf "--- Mathematics Background ---" crlf)
   (bind ?math       (ask "Do you have basic math knowledge?"))
   (bind ?stats      (ask "Do you know statistics and probability?"))
   (bind ?linalg     (ask "Do you know linear algebra?"))
   (bind ?calc       (ask "Do you know calculus?"))
   
   ;; AI/ML Knowledge
   (printout t crlf "--- AI/ML Knowledge ---" crlf)
   (bind ?basics     (ask "Do you know AI fundamentals?"))
   (bind ?ml         (ask "Do you know Machine Learning basics?"))
   (bind ?dl         (ask "Do you know Deep Learning?"))
   
   ;; Interests
   (printout t crlf "--- Areas of Interest ---" crlf)
   (bind ?cv         (ask "Are you interested in Computer Vision?"))
   (bind ?nlp        (ask "Are you interested in NLP?"))
   (bind ?robotics   (ask "Are you interested in Robotics?"))
   (bind ?data       (ask "Are you interested in Data Mining/Science?"))
   (bind ?rl         (ask "Are you interested in Reinforcement Learning?"))
   (bind ?gen        (ask "Are you interested in Generative AI (GPT, DALL-E)?"))
   (bind ?mlops      (ask "Are you interested in MLOps/Production?"))
   (bind ?research   (ask "Are you interested in Research?"))
   (bind ?industry   (ask "Are you interested in Industry Applications?"))
   
   ;; Goals
   (printout t crlf "--- Career Goals ---" crlf)
   (bind ?job        (ask "Is your goal to get a job?"))
   (bind ?res-goal   (ask "Is your goal academic research?"))
   (bind ?startup    (ask "Is your goal to start a business/startup?"))
   
   ;; Constraints
   (printout t crlf "--- Constraints ---" crlf)
   (bind ?tlow       (ask "Do you have limited time to study?"))
   (bind ?budget     (ask "Do you have limited budget?"))
   (bind ?eng        (ask "Is your English level good?"))
   (bind ?edu        (ask "Do you have university education?"))
   (bind ?gpu        (ask "Do you have access to GPU?"))

   (assert (user
              (python ?python)
              (programming-exp ?prog-exp)
              (math ?math)
              (statistics ?stats)
              (linear-algebra ?linalg)
              (calculus ?calc)
              (ai-basics ?basics)
              (ml-knowledge ?ml)
              (dl-knowledge ?dl)
              (interest-cv ?cv)
              (interest-nlp ?nlp)
              (interest-robotics ?robotics)
              (interest-data ?data)
              (interest-rl ?rl)
              (interest-generative ?gen)
              (interest-mlops ?mlops)
              (interest-research ?research)
              (interest-industry ?industry)
              (goal-job ?job)
              (goal-research ?res-goal)
              (goal-startup ?startup)
              (time-low ?tlow)
              (budget-low ?budget)
              (english-level ?eng)
              (education-level ?edu)
              (has-gpu ?gpu)
            ))
   
   (printout t crlf)
   (print-header "ANALYSIS & RECOMMENDATIONS")
)


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; 5) Foundation Rules (1-10) 
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(defrule r1-no-python-no-math
   (declare (salience 90))
   (user (python no) (math no))
   =>
   (printout t crlf "[CRITICAL] You need to start with basics:" crlf)
   (printout t "  1. Learn Python (Codecademy, Python.org tutorial)" crlf)
   (printout t "  2. Learn basic math (Khan Academy)" crlf)
   (printout t "  Timeline: 2-3 months" crlf)
   (assert (skill-level (area foundation) (level beginner)))
)

(defrule r2-no-python-yes-math
   (declare (salience 90))
   (user (python no) (math yes))
   =>
   (printout t crlf "[PRIORITY] Learn Python first:" crlf)
   (printout t "  - Python for Data Science (DataCamp)" crlf)
   (printout t "  - Automate the Boring Stuff with Python" crlf)
   (printout t "  Timeline: 1-2 months" crlf)
)

(defrule r3-yes-python-no-math
   (declare (salience 90))
   (user (python yes) (math no))
   =>
   (printout t crlf "[PRIORITY] Learn Mathematics for AI:" crlf)
   (printout t "  - Khan Academy (Algebra, Statistics)" crlf)
   (printout t "  - Mathematics for Machine Learning (Coursera)" crlf)
   (printout t "  Timeline: 2-3 months" crlf)
)

(defrule r4-no-statistics
   (declare (salience 85))
   (user (python yes) (math yes) (statistics no))
   =>
   (printout t crlf "[IMPORTANT] Learn Statistics & Probability:" crlf)
   (printout t "  - Statistics with Python (Coursera)" crlf)
   (printout t "  - Think Stats (Free Book)" crlf)
   (printout t "  Timeline: 1 month" crlf)
)

(defrule r5-no-linear-algebra
   (declare (salience 85))
   (user (python yes) (math yes) (linear-algebra no) (interest-cv yes))
   =>
   (printout t crlf "[IMPORTANT] Linear Algebra is essential for CV:" crlf)
   (printout t "  - 3Blue1Brown Linear Algebra (YouTube)" crlf)
   (printout t "  - MIT 18.06 Linear Algebra" crlf)
   (printout t "  Timeline: 1-2 months" crlf)
)

(defrule r6-no-calculus-dl
   (declare (salience 85))
   (user (python yes) (calculus no) (dl-knowledge no))
   =>
   (printout t crlf "[RECOMMENDED] Learn Calculus for Deep Learning:" crlf)
   (printout t "  - 3Blue1Brown Calculus (YouTube)" crlf)
   (printout t "  - Khan Academy Calculus" crlf)
   (printout t "  Timeline: 1 month" crlf)
)

(defrule r7-no-ai-basics
   (declare (salience 80))
   (user (python yes) (math yes) (ai-basics no))
   =>
   (printout t crlf "[FOUNDATION] Start with AI Basics:" crlf)
   (printout t "  - AI For Everyone (Coursera - Andrew Ng)" crlf)
   (printout t "  - Elements of AI (Free)" crlf)
   (printout t "  Timeline: 2-3 weeks" crlf)
)

(defrule r8-no-ml-knowledge
   (declare (salience 75))
   (user (python yes) (math yes) (ai-basics yes) (ml-knowledge no))
   =>
   (printout t crlf "[CORE] Learn Machine Learning:" crlf)
   (printout t "  - Machine Learning (Coursera - Andrew Ng)" crlf)
   (printout t "  - Hands-On ML with Scikit-Learn (Book)" crlf)
   (printout t "  - Practice on Kaggle" crlf)
   (printout t "  Timeline: 2-3 months" crlf)
)

(defrule r9-no-dl-knowledge
   (declare (salience 70))
   (user (python yes) (ml-knowledge yes) (dl-knowledge no))
   =>
   (printout t crlf "[NEXT STEP] Learn Deep Learning:" crlf)
   (printout t "  - Deep Learning Specialization (Coursera)" crlf)
   (printout t "  - Fast.ai Practical Deep Learning" crlf)
   (printout t "  - PyTorch/TensorFlow tutorials" crlf)
   (printout t "  Timeline: 2-3 months" crlf)
)

(defrule r10-complete-foundation
   (declare (salience 65))
   (user (python yes) (math yes) (statistics yes) (ml-knowledge yes) (dl-knowledge yes))
   =>
   (printout t crlf "[EXCELLENT] Strong foundation detected!" crlf)
   (printout t "  You're ready for specialization paths." crlf)
   (assert (skill-level (area foundation) (level advanced)))
)


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; 6) Computer Vision Rules (11-18)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(defrule r11-cv-beginner
   (declare (salience 60))
   (user (python yes) (interest-cv yes) (dl-knowledge no))
   =>
   (printout t crlf "[CV PATH - Beginner]" crlf)
   (printout t "  1. Image Processing with OpenCV" crlf)
   (printout t "  2. Basic CNN concepts" crlf)
   (printout t "  3. Simple image classification projects" crlf)
)

(defrule r12-cv-intermediate
   (declare (salience 60))
   (user (python yes) (interest-cv yes) (dl-knowledge yes))
   =>
   (printout t crlf "[CV PATH - Intermediate to Advanced]" crlf)
   (printout t "  1. CS231n Stanford (YouTube)" crlf)
   (printout t "  2. Object Detection (YOLO, Faster R-CNN)" crlf)
   (printout t "  3. Image Segmentation (U-Net, Mask R-CNN)" crlf)
   (printout t "  4. GANs for image generation" crlf)
   (printout t "  5. Vision Transformers (ViT)" crlf)
)

(defrule r13-cv-research
   (declare (salience 55))
   (user (interest-cv yes) (interest-research yes) (dl-knowledge yes))
   =>
   (printout t crlf "[CV RESEARCH PATH]" crlf)
   (printout t "  - Read papers from CVPR, ICCV, ECCV" crlf)
   (printout t "  - Implement papers from scratch" crlf)
   (printout t "  - Focus on: Self-supervised learning, NeRF, Diffusion" crlf)
)

(defrule r14-cv-industry
   (declare (salience 55))
   (user (interest-cv yes) (interest-industry yes))
   =>
   (printout t crlf "[CV INDUSTRY PATH]" crlf)
   (printout t "  - Edge deployment (TensorRT, ONNX)" crlf)
   (printout t "  - Real-time processing optimization" crlf)
   (printout t "  - Camera systems and calibration" crlf)
)

(defrule r15-cv-medical
   (declare (salience 55))
   (user (interest-cv yes) (interest-research yes) (education-level yes))
   =>
   (printout t crlf "[MEDICAL IMAGING SPECIALIZATION]" crlf)
   (printout t "  - Medical Image Analysis" crlf)
   (printout t "  - 3D imaging (CT, MRI processing)" crlf)
   (printout t "  - MONAI framework" crlf)
)

(defrule r16-cv-autonomous
   (declare (salience 55))
   (user (interest-cv yes) (interest-robotics yes))
   =>
   (printout t crlf "[AUTONOMOUS SYSTEMS CV]" crlf)
   (printout t "  - SLAM (Simultaneous Localization and Mapping)" crlf)
   (printout t "  - Depth estimation" crlf)
   (printout t "  - 3D object detection" crlf)
   (printout t "  - Sensor fusion" crlf)
)

(defrule r17-cv-no-gpu
   (declare (salience 50))
   (user (interest-cv yes) (has-gpu no))
   =>
   (printout t crlf "[CV WITHOUT GPU]" crlf)
   (printout t "  - Use Google Colab (Free GPU)" crlf)
   (printout t "  - Kaggle Notebooks" crlf)
   (printout t "  - Start with small datasets" crlf)
)

(defrule r18-cv-generative
   (declare (salience 50))
   (user (interest-cv yes) (interest-generative yes) (dl-knowledge yes))
   =>
   (printout t crlf "[GENERATIVE CV PATH]" crlf)
   (printout t "  - GANs (StyleGAN, CycleGAN)" crlf)
   (printout t "  - Diffusion Models (Stable Diffusion)" crlf)
   (printout t "  - Neural Style Transfer" crlf)
   (printout t "  - Image-to-Image translation" crlf)
)


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; 7) NLP Rules (19-28)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(defrule r19-nlp-beginner
   (declare (salience 60))
   (user (python yes) (interest-nlp yes) (ml-knowledge no))
   =>
   (printout t crlf "[NLP PATH - Beginner]" crlf)
   (printout t "  1. Text preprocessing basics" crlf)
   (printout t "  2. NLTK library" crlf)
   (printout t "  3. Bag of Words, TF-IDF" crlf)
   (printout t "  4. Simple sentiment analysis" crlf)
)

(defrule r20-nlp-intermediate
   (declare (salience 60))
   (user (python yes) (interest-nlp yes) (ml-knowledge yes) (dl-knowledge no))
   =>
   (printout t crlf "[NLP PATH - Intermediate]" crlf)
   (printout t "  1. Word Embeddings (Word2Vec, GloVe)" crlf)
   (printout t "  2. RNNs and LSTMs" crlf)
   (printout t "  3. Sequence-to-Sequence models" crlf)
   (printout t "  4. spaCy for NLP pipelines" crlf)
)

(defrule r21-nlp-advanced
   (declare (salience 60))
   (user (python yes) (interest-nlp yes) (dl-knowledge yes))
   =>
   (printout t crlf "[NLP PATH - Advanced]" crlf)
   (printout t "  1. Transformers architecture" crlf)
   (printout t "  2. BERT, GPT, T5 models" crlf)
   (printout t "  3. Hugging Face ecosystem" crlf)
   (printout t "  4. Fine-tuning pretrained models" crlf)
   (printout t "  5. CS224N Stanford NLP" crlf)
)

(defrule r22-nlp-llm
   (declare (salience 55))
   (user (interest-nlp yes) (interest-generative yes) (dl-knowledge yes))
   =>
   (printout t crlf "[LARGE LANGUAGE MODELS PATH]" crlf)
   (printout t "  - LLM fundamentals" crlf)
   (printout t "  - Prompt Engineering" crlf)
   (printout t "  - RAG (Retrieval Augmented Generation)" crlf)
   (printout t "  - LangChain, LlamaIndex" crlf)
   (printout t "  - Fine-tuning with LoRA, QLoRA" crlf)
)

(defrule r23-nlp-chatbot
   (declare (salience 50))
   (user (interest-nlp yes) (interest-industry yes))
   =>
   (printout t crlf "[CONVERSATIONAL AI PATH]" crlf)
   (printout t "  - Dialogue systems" crlf)
   (printout t "  - Intent classification" crlf)
   (printout t "  - Entity extraction" crlf)
   (printout t "  - Rasa framework" crlf)
)

(defrule r24-nlp-research
   (declare (salience 55))
   (user (interest-nlp yes) (interest-research yes))
   =>
   (printout t crlf "[NLP RESEARCH PATH]" crlf)
   (printout t "  - Read ACL, EMNLP, NAACL papers" crlf)
   (printout t "  - Focus areas: Interpretability, Multilinguality" crlf)
   (printout t "  - Benchmark participation (GLUE, SuperGLUE)" crlf)
)

(defrule r25-nlp-multilingual
   (declare (salience 50))
   (user (interest-nlp yes) (english-level no))
   =>
   (printout t crlf "[MULTILINGUAL NLP]" crlf)
   (printout t "  - mBERT, XLM-RoBERTa" crlf)
   (printout t "  - Cross-lingual transfer" crlf)
   (printout t "  - Low-resource language techniques" crlf)
)

(defrule r26-nlp-information-extraction
   (declare (salience 50))
   (user (interest-nlp yes) (interest-data yes))
   =>
   (printout t crlf "[INFORMATION EXTRACTION PATH]" crlf)
   (printout t "  - Named Entity Recognition" crlf)
   (printout t "  - Relation Extraction" crlf)
   (printout t "  - Knowledge Graph construction" crlf)
   (printout t "  - Question Answering systems" crlf)
)

(defrule r27-nlp-speech
   (declare (salience 50))
   (user (interest-nlp yes) (interest-cv yes))
   =>
   (printout t crlf "[SPEECH + NLP (MULTIMODAL)]" crlf)
   (printout t "  - Speech Recognition (Whisper)" crlf)
   (printout t "  - Text-to-Speech" crlf)
   (printout t "  - Audio-Visual learning" crlf)
)

(defrule r28-nlp-summarization
   (declare (salience 45))
   (user (interest-nlp yes) (time-low yes))
   =>
   (printout t crlf "[QUICK NLP PROJECT IDEAS]" crlf)
   (printout t "  - Text summarization with pretrained models" crlf)
   (printout t "  - Sentiment analysis API" crlf)
   (printout t "  - Simple chatbot with transformers" crlf)
)


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; 8) Data Science/Mining Rules (29-36)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(defrule r29-data-beginner
   (declare (salience 60))
   (user (python yes) (interest-data yes) (statistics no))
   =>
   (printout t crlf "[DATA SCIENCE - Beginner]" crlf)
   (printout t "  1. Learn Pandas, NumPy" crlf)
   (printout t "  2. Data visualization (Matplotlib, Seaborn)" crlf)
   (printout t "  3. Exploratory Data Analysis" crlf)
   (printout t "  4. Basic statistics" crlf)
)

(defrule r30-data-intermediate
   (declare (salience 60))
   (user (python yes) (interest-data yes) (statistics yes) (ml-knowledge no))
   =>
   (printout t crlf "[DATA SCIENCE - Intermediate]" crlf)
   (printout t "  1. Feature Engineering" crlf)
   (printout t "  2. ML algorithms for tabular data" crlf)
   (printout t "  3. XGBoost, LightGBM, CatBoost" crlf)
   (printout t "  4. Cross-validation techniques" crlf)
)

(defrule r31-data-advanced
   (declare (salience 55))
   (user (interest-data yes) (ml-knowledge yes))
   =>
   (printout t crlf "[DATA SCIENCE - Advanced]" crlf)
   (printout t "  - Time Series Analysis" crlf)
   (printout t "  - A/B Testing" crlf)
   (printout t "  - Causal Inference" crlf)
   (printout t "  - AutoML tools" crlf)
)

(defrule r32-data-mining
   (declare (salience 55))
   (user (interest-data yes) (ml-knowledge yes))
   =>
   (printout t crlf "[DATA MINING SPECIALIZATION]" crlf)
   (printout t "  - Association Rules (Apriori)" crlf)
   (printout t "  - Clustering (K-Means, DBSCAN, Hierarchical)" crlf)
   (printout t "  - Anomaly Detection" crlf)
   (printout t "  - Dimensionality Reduction (PCA, t-SNE, UMAP)" crlf)
)

(defrule r33-data-big
   (declare (salience 50))
   (user (interest-data yes) (interest-industry yes))
   =>
   (printout t crlf "[BIG DATA PATH]" crlf)
   (printout t "  - Apache Spark (PySpark)" crlf)
   (printout t "  - Distributed computing" crlf)
   (printout t "  - Data pipelines (Airflow)" crlf)
   (printout t "  - Cloud platforms (AWS, GCP, Azure)" crlf)
)

(defrule r34-data-visualization
   (declare (salience 50))
   (user (interest-data yes) (programming-exp yes))
   =>
   (printout t crlf "[DATA VISUALIZATION PATH]" crlf)
   (printout t "  - Advanced Matplotlib" crlf)
   (printout t "  - Plotly for interactive viz" crlf)
   (printout t "  - Dashboard creation (Streamlit, Dash)" crlf)
   (printout t "  - Tableau/Power BI basics" crlf)
)

(defrule r35-data-kaggle
   (declare (salience 50))
   (user (interest-data yes) (goal-job yes))
   =>
   (printout t crlf "[KAGGLE COMPETITION PATH]" crlf)
   (printout t "  - Start with Getting Started competitions" crlf)
   (printout t "  - Learn from top solutions" crlf)
   (printout t "  - Build portfolio with medals" crlf)
   (printout t "  - Network with community" crlf)
)

(defrule r36-data-sql
   (declare (salience 55))
   (user (interest-data yes) (goal-job yes))
   =>
   (printout t crlf "[ESSENTIAL: SQL Skills]" crlf)
   (printout t "  - SQL fundamentals" crlf)
   (printout t "  - Advanced queries (window functions)" crlf)
   (printout t "  - Database design basics" crlf)
   (printout t "  - SQLAlchemy for Python" crlf)
)


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; 9) Reinforcement Learning Rules (37-41)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(defrule r37-rl-beginner
   (declare (salience 60))
   (user (python yes) (interest-rl yes) (ml-knowledge no))
   =>
   (printout t crlf "[RL PATH - Beginner]" crlf)
   (printout t "  1. Learn ML basics first" crlf)
   (printout t "  2. Understand MDP, Value functions" crlf)
   (printout t "  3. OpenAI Gym environments" crlf)
   (printout t "  4. Sutton & Barto book (Free online)" crlf)
)

(defrule r38-rl-intermediate
   (declare (salience 55))
   (user (python yes) (interest-rl yes) (ml-knowledge yes))
   =>
   (printout t crlf "[RL PATH - Intermediate]" crlf)
   (printout t "  1. Q-Learning, SARSA" crlf)
   (printout t "  2. Deep Q-Networks (DQN)" crlf)
   (printout t "  3. Policy Gradient methods" crlf)
   (printout t "  4. David Silver's RL course" crlf)
)

(defrule r39-rl-advanced
   (declare (salience 50))
   (user (interest-rl yes) (dl-knowledge yes))
   =>
   (printout t crlf "[RL PATH - Advanced]" crlf)
   (printout t "  - Actor-Critic methods (A3C, PPO, SAC)" crlf)
   (printout t "  - Model-based RL" crlf)
   (printout t "  - Multi-agent RL" crlf)
   (printout t "  - Stable Baselines3 library" crlf)
)

(defrule r40-rl-robotics
   (declare (salience 50))
   (user (interest-rl yes) (interest-robotics yes))
   =>
   (printout t crlf "[RL FOR ROBOTICS]" crlf)
   (printout t "  - Sim-to-Real transfer" crlf)
   (printout t "  - MuJoCo, PyBullet simulators" crlf)
   (printout t "  - Robot manipulation tasks" crlf)
   (printout t "  - Isaac Gym (NVIDIA)" crlf)
)

(defrule r41-rl-games
   (declare (salience 45))
   (user (interest-rl yes) (time-low no))
   =>
   (printout t crlf "[RL FOR GAMES]" crlf)
   (printout t "  - Atari games with DQN" crlf)
   (printout t "  - Unity ML-Agents" crlf)
   (printout t "  - AlphaGo/AlphaZero concepts" crlf)
)


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; 10) Robotics Rules (42-46)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(defrule r42-robotics-beginner
   (declare (salience 60))
   (user (interest-robotics yes) (programming-exp no))
   =>
   (printout t crlf "[ROBOTICS - Beginner]" crlf)
   (printout t "  1. Learn Python/C++ basics" crlf)
   (printout t "  2. Arduino/Raspberry Pi projects" crlf)
   (printout t "  3. Basic control theory" crlf)
)

(defrule r43-robotics-software
   (declare (salience 55))
   (user (interest-robotics yes) (python yes))
   =>
   (printout t crlf "[ROBOTICS SOFTWARE PATH]" crlf)
   (printout t "  - ROS/ROS2 (Robot Operating System)" crlf)
   (printout t "  - Gazebo simulation" crlf)
   (printout t "  - Motion planning" crlf)
   (printout t "  - SLAM algorithms" crlf)
)

(defrule r44-robotics-perception
   (declare (salience 50))
   (user (interest-robotics yes) (interest-cv yes))
   =>
   (printout t crlf "[ROBOT PERCEPTION]" crlf)
   (printout t "  - Sensor processing (LiDAR, cameras)" crlf)
   (printout t "  - Point cloud processing" crlf)
   (printout t "  - 3D object detection" crlf)
   (printout t "  - Visual SLAM" crlf)
)

(defrule r45-robotics-manipulation
   (declare (salience 50))
   (user (interest-robotics yes) (interest-rl yes))
   =>
   (printout t crlf "[ROBOT MANIPULATION]" crlf)
   (printout t "  - Inverse kinematics" crlf)
   (printout t "  - Grasp planning" crlf)
   (printout t "  - RL for manipulation" crlf)
   (printout t "  - MoveIt framework" crlf)
)

(defrule r46-robotics-autonomous
   (declare (salience 50))
   (user (interest-robotics yes) (interest-industry yes))
   =>
   (printout t crlf "[AUTONOMOUS VEHICLES]" crlf)
   (printout t "  - CARLA simulator" crlf)
   (printout t "  - Sensor fusion" crlf)
   (printout t "  - Path planning algorithms" crlf)
   (printout t "  - Udacity Self-Driving Car ND" crlf)
)


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; 11) MLOps & Production Rules (47-52)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(defrule r47-mlops-beginner
   (declare (salience 55))
   (user (interest-mlops yes) (ml-knowledge yes))
   =>
   (printout t crlf "[MLOPS - Beginner]" crlf)
   (printout t "  1. Version control (Git)" crlf)
   (printout t "  2. Virtual environments" crlf)
   (printout t "  3. Docker basics" crlf)
   (printout t "  4. API creation (FastAPI/Flask)" crlf)
)

(defrule r48-mlops-intermediate
   (declare (salience 50))
   (user (interest-mlops yes) (interest-industry yes))
   =>
   (printout t crlf "[MLOPS - Intermediate]" crlf)
   (printout t "  - MLflow for experiment tracking" crlf)
   (printout t "  - Model versioning (DVC)" crlf)
   (printout t "  - CI/CD pipelines" crlf)
   (printout t "  - Kubernetes basics" crlf)
)

(defrule r49-mlops-advanced
   (declare (salience 45))
   (user (interest-mlops yes) (goal-job yes))
   =>
   (printout t crlf "[MLOPS - Advanced]" crlf)
   (printout t "  - Model monitoring & drift detection" crlf)
   (printout t "  - Feature stores (Feast)" crlf)
   (printout t "  - Kubeflow pipelines" crlf)
   (printout t "  - AWS SageMaker / GCP Vertex AI" crlf)
)

(defrule r50-model-optimization
   (declare (salience 45))
   (user (interest-mlops yes) (dl-knowledge yes))
   =>
   (printout t crlf "[MODEL OPTIMIZATION]" crlf)
   (printout t "  - Quantization (INT8)" crlf)
   (printout t "  - Pruning techniques" crlf)
   (printout t "  - Knowledge distillation" crlf)
   (printout t "  - ONNX export" crlf)
)

(defrule r51-edge-deployment
   (declare (salience 45))
   (user (interest-mlops yes) (interest-cv yes))
   =>
   (printout t crlf "[EDGE DEPLOYMENT]" crlf)
   (printout t "  - TensorRT optimization" crlf)
   (printout t "  - TFLite for mobile" crlf)
   (printout t "  - Jetson deployment" crlf)
   (printout t "  - OpenVINO for Intel" crlf)
)

(defrule r52-cloud-ml
   (declare (salience 45))
   (user (interest-mlops yes) (has-gpu no))
   =>
   (printout t crlf "[CLOUD ML PLATFORMS]" crlf)
   (printout t "  - Google Cloud AI Platform" crlf)
   (printout t "  - AWS SageMaker" crlf)
   (printout t "  - Azure ML" crlf)
   (printout t "  - Serverless ML deployment" crlf)
)


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; 12) Career & Goal Rules (53-60)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(defrule r53-job-preparation
   (declare (salience 40))
   (user (goal-job yes) (ml-knowledge yes))
   =>
   (printout t crlf "[JOB PREPARATION]" crlf)
   (printout t "  - Build portfolio (3-5 projects)" crlf)
   (printout t "  - GitHub profile optimization" crlf)
   (printout t "  - Practice coding interviews (LeetCode)" crlf)
   (printout t "  - ML system design preparation" crlf)
)

(defrule r54-research-preparation
   (declare (salience 40))
   (user (goal-research yes) (dl-knowledge yes))
   =>
   (printout t crlf "[RESEARCH PREPARATION]" crlf)
   (printout t "  - Read papers systematically" crlf)
   (printout t "  - Reproduce paper results" crlf)
   (printout t "  - Contribute to open source" crlf)
   (printout t "  - Connect with research labs" crlf)
)

(defrule r55-startup-preparation
   (declare (salience 40))
   (user (goal-startup yes) (ml-knowledge yes))
   =>
   (printout t crlf "[STARTUP PREPARATION]" crlf)
   (printout t "  - Focus on practical solutions" crlf)
   (printout t "  - Learn product development" crlf)
   (printout t "  - Understand business metrics" crlf)
   (printout t "  - Build MVP quickly" crlf)
)

(defrule r56-time-constrained
   (declare (salience 50))
   (user (time-low yes) (ml-knowledge no))
   =>
   (printout t crlf "[TIME-EFFICIENT LEARNING]" crlf)
   (printout t "  - Fast.ai courses (practical first)" crlf)
   (printout t "  - Focus on one specialization" crlf)
   (printout t "  - Use pretrained models" crlf)
   (printout t "  - Project-based learning" crlf)
)

(defrule r57-budget-constrained
   (declare (salience 50))
   (user (budget-low yes))
   =>
   (printout t crlf "[FREE RESOURCES]" crlf)
   (printout t "  - Coursera (audit mode)" crlf)
   (printout t "  - Fast.ai (completely free)" crlf)
   (printout t "  - YouTube channels (3Blue1Brown, Sentdex)" crlf)
   (printout t "  - Free books online" crlf)
   (printout t "  - Google Colab for compute" crlf)
)

(defrule r58-english-barrier
   (declare (salience 50))
   (user (english-level no))
   =>
   (printout t crlf "[NON-ENGLISH RESOURCES]" crlf)
   (printout t "  - Look for translated courses" crlf)
   (printout t "  - Use translation tools while learning" crlf)
   (printout t "  - Gradually improve technical English" crlf)
   (printout t "  - Find local community groups" crlf)
)

(defrule r59-no-formal-education
   (declare (salience 45))
   (user (education-level no) (goal-job yes))
   =>
   (printout t crlf "[SELF-TAUGHT PATH]" crlf)
   (printout t "  - Focus heavily on portfolio" crlf)
   (printout t "  - Get certifications (Google, AWS)" crlf)
   (printout t "  - Contribute to open source" crlf)
   (printout t "  - Network actively" crlf)
)

(defrule r60-generative-ai-focus
   (declare (salience 55))
   (user (interest-generative yes) (dl-knowledge yes))
   =>
   (printout t crlf "[GENERATIVE AI SPECIALIZATION]" crlf)
   (printout t "  - Transformers deep dive" crlf)
   (printout t "  - Diffusion models (theory + practice)" crlf)
   (printout t "  - LLM fine-tuning" crlf)
   (printout t "  - Prompt engineering" crlf)
   (printout t "  - AI safety and ethics" crlf)
)


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; 13) Final Summary Rules
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(defrule final-summary
   (declare (salience -10))
   (user)
   =>
   (printout t crlf)
   (print-header "RECOMMENDED STUDY TIMELINE")
   (printout t crlf)
   (printout t "Phase 1 (Month 1-2): Foundation" crlf)
   (printout t "  - Programming & Math basics" crlf)
   (printout t crlf)
   (printout t "Phase 2 (Month 3-5): Core ML/DL" crlf)
   (printout t "  - Machine Learning fundamentals" crlf)
   (printout t "  - Deep Learning basics" crlf)
   (printout t crlf)
   (printout t "Phase 3 (Month 6-9): Specialization" crlf)
   (printout t "  - Focus on your chosen area" crlf)
   (printout t "  - Build projects" crlf)
   (printout t crlf)
   (printout t "Phase 4 (Month 10-12): Advanced & Portfolio" crlf)
   (printout t "  - Advanced topics" crlf)
   (printout t "  - Real-world projects" crlf)
   (printout t "  - Job/Research preparation" crlf)
)

(defrule end-system
   (declare (salience -100))
   (user)
   =>
   (printout t crlf)
   (print-header "ANALYSIS COMPLETED")
   (printout t crlf)
   (printout t "Tips for Success:" crlf)
   (printout t "  1. Consistency is key - study daily" crlf)
   (printout t "  2. Build projects, don't just watch tutorials" crlf)
   (printout t "  3. Join communities (linkedin, Discord, Reddit, Twitter,etc)" crlf)
   (printout t "  4. Share your learning journey" crlf)
   (printout t "  5. Never stop learning!" crlf)
   (printout t crlf)
   (printout t "Good luck on your AI journey! " crlf)
   (print-separator)
)