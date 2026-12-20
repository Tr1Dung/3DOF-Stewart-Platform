% setup_simulation.m
% Run once per MATLAB session before opening the models. Works from any
% location because it only uses the folder this script lives in.
here = fileparts(mfilename('fullpath'));
addpath(here);                         % so models find the data file and STEP geometry
cd(here);
fprintf('Stewart platform simulation folder on path: %s\n', here);
fprintf('Open Stewart_Model.slx, Stewart_Controller_Algorithm.slx or Full_Digital_Twin.slx.\n');
