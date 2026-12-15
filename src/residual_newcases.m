function r = residual_newcases(p, y, gamma)
% RESIDUAL_NEWCASES  log(model) - log(data) for new cases per day (Experiment 3).
%   p = log([beta; I0; K; gamma]). Fitting logs keeps every unknown positive.
%   K  = people who could become REPORTED cases in this wave
%   I0 = number infected at the start
%   gamma = [] : gamma is fitted;  a number : gamma is fixed there, p has 3 entries
q = exp(p);
if isempty(gamma), g = q(4); else, g = gamma; end
if ~all(isfinite(q)) || q(2) >= q(3) || q(1) > rate_limit() || g > rate_limit()
    r = NaN(numel(y), 1); return
end
[~, new] = sir_model(q(1), g, q(2)/q(3), numel(y));
m = q(3)*new;
if ~all(isfinite(m)) || any(m <= 0), r = NaN(numel(y), 1); return, end
r = log(m) - log(y);
end
