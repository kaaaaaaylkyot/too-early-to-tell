function cfg = project_settings(here, quick)
% PROJECT_SETTINGS  All parameters of the project in one place.
cfg.seed = 176;                 % random seed for the simulated noise

% True outbreak used in Experiments 1 and 2
cfg.beta  = 0.5;                % infection rate per day
cfg.gamma = 0.2;                % recovery rate per day (ill for 5 days on average)
cfg.i0    = 1e-4;               % share infected at day 0 (1 in 10,000)

% Solvers: the SAME limits for all three, so the comparison is fair
cfg.opts.tol   = 1e-8;          % stop when the step (BFGS: gradient) is below this
cfg.opts.maxit = 200;           % iteration limit
cfg.opts.mu0   = 0.01;          % Levenberg-Marquardt: first damping value
cfg.opts.lower = [];            % lower bounds (none, unless an experiment sets them)
cfg.success    = 1e-4;          % success = within 0.01% of the lowest error found

% Experiment 1
cfg.e1.days     = [20 40 60];
cfg.e1.noise    = 0.05;
cfg.e1.datasets = 20;
cfg.e1.beta0    = linspace(0.05, 2, 10);     % 10 x 10 grid of starting guesses
cfg.e1.gamma0   = linspace(0.05, 1, 10);

% Experiment 2
cfg.e2.days     = 10:5:40;
cfg.e2.noise    = [0.01 0.05 0.10];
cfg.e2.datasets = 300;
cfg.e2.prior    = [0.24 0.05];  % the fix: gamma is about 0.24 +/- 0.05 (20% too high on purpose)

% Experiment 3
cfg.e3.start     = [2021 12 28];             % day 1
cfg.e3.ndays     = 63;                       % day 63 = 28 Feb 2022
cfg.e3.windows   = [10 14 21 28 42 63];
cfg.e3.gamma_fix = 0.2;                      % the fix: assume 5 infectious days
cfg.e3.solver_windows = [14 28 63];

fig = fullfile(here, 'figures');  res = fullfile(here, 'results');
if quick
    cfg.e1.datasets = 2;  cfg.e1.beta0 = [0.3 1.2];  cfg.e1.gamma0 = [0.1 0.6];
    cfg.e2.datasets = 5;  cfg.e2.days = [15 25 40];
    cfg.e3.windows = [14 28];  cfg.e3.solver_windows = 14;
    fig = fullfile(fig, 'quick_test');  res = fullfile(res, 'quick_test');
end
if ~exist(fig, 'dir'), mkdir(fig); end
if ~exist(res, 'dir'), mkdir(res); end
cfg.quick = quick;
cfg.figures = fig;
cfg.numbers_file = fullfile(res, 'NUMBERS.md');
cfg.data_file = fullfile(here, 'data', 'jhu_philippines_confirmed.csv');
cfg.clean_file = fullfile(res, 'ph_omicron_2022.csv');
end
