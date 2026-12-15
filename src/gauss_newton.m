function [p, f, it, runs] = gauss_newton(res, p, opts)
% GAUSS_NEWTON  Baseline. Solve min ||J*d + r|| and always take the full step.
%   res = residual function, p = starting guess (column)
%   f = final sum of squares, it = iterations, runs = number of times the model was solved
n = numel(p);  r = res(p);  f = sum_squares(r);  runs = 1;  it = 0;
while it < opts.maxit && isfinite(f)
    it = it + 1;
    J = jacobian(res, p, r);  runs = runs + n;
    if ~all(isfinite(J(:))), f = Inf; break, end
    d = least_squares_step(J, r, 0);
    p = p + d;
    r = res(p);  f = sum_squares(r);  runs = runs + 1;
    if norm(d) < opts.tol, break, end
end
end
