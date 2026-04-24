1. Run run_test.m to execute the SAT relaxation experiments:
   (a) It serves as a master script to run batch tests on SAT datasets using different solver modes and relaxation techniques.
   (b) It executes three main testing scenarios:
       - Case 1: Affine Facial Reduction (FRA) Only.
       - Case 2: Linear Relaxation with Strong SDP.
       - Case 3: Quadratic Relaxation with Shor's SDP.
   (c) The terminal output is recorded in a timestamped "diary_*.txt" file, and the results are saved in the SAT_RESULTS folder.
   (d) For SDP relaxations, the script runs the solver in a separate MATLAB process by default (robust mode) to prevent memory overflow and segmentation faults.

2. How can I customize the tests?
   SAT_batch_test(options) processes dataset directories in "SAT_DATA". You can customize the test execution using the options struct:
   - options.mode: Execution mode (1: FRA only, 2: Full relaxations)
   - options.obj_mode: Objective type ('linear', 'quadratic')
   - options.relaxation: Type of SDP relaxation to use (e.g., 'SDP_STRONG', 'SDP_SHOR')
   - options.robust: Boolean; if true, runs SDP in a separate MATLAB process for memory safety

3. Structure of the folder/codes
-autoFRcode_MPC_rev3
-SAT_DATA            "SAT datasets are saved here"
-SAT_RESULTS         "Results of the tests and experiments are saved here"
-YALMIP-master       "YALMIP is needed for SDP tests"
run_test.m           "Master script to execute SAT relaxation experiments"
SAT_batch_test.m     "Batch test script for applying FRA/relaxations over dataset instances"
SAT_ILP_FEA.m        "Constructs the ILP formulation for the SAT instances"
SAT_relaxation.m     "Solves the standard SDP or RLT relaxations"
SAT_FR_relaxation.m  "Solves the facially reduced SDP relaxations"
Robust_SAT_SDP.m     "Wrapper to solve SDPs in a separate MATLAB instance (for robust execution)"
Robust_SAT_SDP_FR.m  "Wrapper to solve facially reduced SDPs in a separate MATLAB instance"
affineFR.m           "implementation of affine FR algorithm"
FRAformat.m          "convert gurobi format to proper format for FRA"
FRAcompute.m         "wrapper for calling one of the FRAs"
loadSATLIB.m         "Helper function to load SAT instances from .cnf files"
robust_sdp_run.mat   "Temporary data file used for process communication during robust SDP runs"