function m = rate_limit()
% RATE_LIMIT  Largest rate (per day) that the solvers may use.
% Runge-Kutta 4 is stable for i' = -gamma*i only when h*gamma < 2.785. With our step
% h = 0.25 that means gamma < 11.1. Above this, the computed curve GROWS although the true
% one decays, and a solver can mistake that fake growth for a good fit (we saw BFGS do it).
% 10 per day is inside the stable range, and already means being ill for only 2.4 hours.
m = 10;
end
