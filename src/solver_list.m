function [names, solvers] = solver_list()
% SOLVER_LIST  The three methods we compare. Gauss-Newton is the baseline.
names = {'Gauss-Newton', 'Levenberg-Marquardt', 'BFGS'};
solvers = {@gauss_newton, @levenberg_marquardt, @bfgs};
end
