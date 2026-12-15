% MAIN  Runs the figure and the three experiments, in order.
%   run.m starts the full version. quick_test.m starts a short one.
%
% MATH 176 mini-project: Too Early to Tell.
% Output: results/NUMBERS.md (all tables) and figures/*.pdf, *.png.
% Needs MATLAB only. No toolboxes.

here = fileparts(mfilename('fullpath'));
if isempty(here), here = pwd; end
addpath(fullfile(here, 'src'));
if ~exist('QUICK', 'var'), QUICK = false; end    % quick_test.m sets this to true

cfg = project_settings(here, QUICK);             % every setting is in src/project_settings.m
fid = fopen(cfg.numbers_file, 'w');
total_time = tic;

say(fid, '# Official numbers\n\n');
if QUICK, say(fid, '**QUICK TEST: do not use these numbers in the report.**\n\n'); end
figure_two_diseases(cfg, fid);                   % why early data is not enough
experiment1(cfg, fid);                           % does the solver reach the best fit?
experiment2(cfg, fid);                           % can we trust the best fit?
experiment3(cfg, fid);                           % Philippine Omicron wave

fclose(fid);
fprintf('\nFinished in %.1f minutes.\nNumbers: %s\n', toc(total_time)/60, cfg.numbers_file);
clear QUICK
