% RUN_TEST  Master script to execute SAT relaxation experiments.
% This script runs batch tests on SAT datasets using different solver modes
% and relaxation techniques, then saves the results.
diary off

% Generate the timestamp using datetime
% Format: '2026-04-23_10-15-05'
ts = string(datetime('now', 'Format', 'yyyy-MM-dd_HH-mm-ss'));

% Construct the filename
diary_file = "diary_" + ts + ".txt";

% Start the diary
diary(diary_file);

% Confirm to the console which file is being written
fprintf('Recording session to: %s\n', diary_file);


% Reset random number generator for reproducibility
rng("default")

% --- Case 1: Affine Facial Reduction (FRA) Only ---
% mode = 1: Only perform affine facial reduction analysis.
% robust = true: Run in separate process for memory safety.
options.mode = 1;
options.robust = true;
EXPoutputs = SAT_batch_test(options);
save('SAT_RESULTS/sat_affineFRA.mat') % Save results with timestamp


% --- Case 2: Linear Relaxation with Strong SDP ---
% mode = 2: Perform full solver relaxations.
% obj_mode = 'linear': Use the linear formulation of SAT.
% relaxation = 'SDP_STRONG': Use strongly constrained SDP relaxation.
options.mode = 2;
options.obj_mode = 'linear';
options.relaxation = 'SDP_STRONG';
options.robust = true;

EXPoutputs = SAT_batch_test(options);
save('SAT_RESULTS/sat_linear.mat') % Save results with timestamp

% --- Case 3: Quadratic Relaxation with Shor's SDP ---
% mode = 2: Perform full solver relaxations.
% obj_mode = 'quadratic': Use the quadratic formulation of SAT.
% relaxation = 'SDP_SHOR': Use Shor's classical SDP relaxation.
options.mode = 2;
options.obj_mode = 'quadratic';
options.relaxation = 'SDP_SHOR';
options.robust = true;

EXPoutputs = SAT_batch_test(options);
save('SAT_RESULTS/sat_quadratic.mat') % Save results with timestamp