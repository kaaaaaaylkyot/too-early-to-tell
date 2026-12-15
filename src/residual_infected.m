function r = residual_infected(p, y, i0, use_log, scale, prior)
% RESIDUAL_INFECTED  Model minus data for Experiments 1 and 2. p = [beta; gamma].
%   use_log = true : differences of log(infected);  false: raw differences
%   scale          : residuals are divided by this (1 = no scaling)
%   prior = [m w]  : adds the row (gamma - m)/w, which is "the fix"; [] = off
% Returns NaN for impossible curves, so that the solvers reject them.
n = numel(y) + ~isempty(prior);
if ~all(isfinite(p)) || any(abs(p) > rate_limit()), r = NaN(n, 1); return, end
m = sir_model(p(1), p(2), i0, numel(y));
if ~all(isfinite(m)) || any(m <= 0), r = NaN(n, 1); return, end
if use_log, r = (log(m) - log(y))/scale; else, r = (m - y)/scale; end
if ~isempty(prior), r = [r; (p(2) - prior(1))/prior(2)]; end
end
