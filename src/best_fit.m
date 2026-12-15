function z = best_fit(y, gamma, opts)
% BEST_FIT  Lowest error that Levenberg-Marquardt finds over all starting guesses.
res = @(p) residual_newcases(p, y, gamma);
P = omicron_starts(y(1), gamma);  z.f = Inf;
for j = 1:size(P, 2)
    [p, f] = levenberg_marquardt(res, P(:, j), opts);
    if f < z.f, z.f = f; z.p = p; end
end
sv = svd(jacobian(res, z.p, res(z.p)));
q = exp(z.p);
z.beta = q(1);  z.I0 = q(2);  z.K = q(3);
if isempty(gamma), z.gamma = q(4); else, z.gamma = gamma; end
z.rmse = sqrt(z.f/numel(y));  z.smin = sv(end);  z.cond = sv(1)/sv(end);
end
