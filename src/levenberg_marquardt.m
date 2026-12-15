function [p, f, it, runs] = levenberg_marquardt(res, p, opts)
% LEVENBERG_MARQUARDT  Gauss-Newton with damping mu.
%   Better step : accept it and divide mu by 5.   Worse step: reject it and multiply mu by 4.
%   opts.lower  : lower bounds ([] = none). An unknown resting on its bound is held there
%                 while the error would only drop by going past it.
n = numel(p);  mu = opts.mu0;
if isempty(opts.lower), lower = -Inf(n, 1); else, lower = opts.lower; end
r = res(p);  f = sum_squares(r);  runs = 1;  it = 0;
if ~isfinite(f), return, end
J = jacobian(res, p, r);  runs = runs + n;
while it < opts.maxit && all(isfinite(J(:)))
    it = it + 1;
    free = ~(p <= lower & J.'*r > 0);
    d = zeros(n, 1);
    d(free) = least_squares_step(J(:, free), r, mu);
    q = max(p + d, lower);
    rq = res(q);  fq = sum_squares(rq);  runs = runs + 1;
    step = norm(q - p);
    if fq < f
        p = q;  r = rq;  f = fq;  mu = mu/5;
        J = jacobian(res, p, r);  runs = runs + n;
    else
        mu = 4*mu;
    end
    if step < opts.tol, break, end
end
end
