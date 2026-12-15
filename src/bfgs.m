function [p, f, it, runs] = bfgs(res, p, opts)
% BFGS  Quasi-Newton method on F(p) = 1/2*||r||^2, with gradient J'*r.
%   H approximates the inverse of the second-derivative matrix.
%   Line search (Armijo): halve the step until F drops enough.
%   opts.lower works as in LEVENBERG_MARQUARDT.
n = numel(p);
if isempty(opts.lower), lower = -Inf(n, 1); else, lower = opts.lower; end
r = res(p);  f = sum_squares(r);  runs = 1;  it = 0;
if ~isfinite(f), return, end
g = jacobian(res, p, r).'*r;  runs = runs + n;
H = eye(n);  was_free = true(n, 1);
while it < opts.maxit && all(isfinite(g))
    free = ~(p <= lower & g > 0);
    if norm(g(free)) < opts.tol, break, end
    it = it + 1;
    if any(free ~= was_free), H = eye(n); was_free = free; end
    d = zeros(n, 1);
    d(free) = -H(free, free)*g(free);
    if g.'*d >= 0, H = eye(n); d(free) = -g(free); end
    t = 1;  found = false;
    while t > 1e-12
        q = max(p + t*d, lower);
        rq = res(q);  fq = sum_squares(rq);  runs = runs + 1;
        if fq/2 <= f/2 + 1e-4*(g.'*(q - p)) && any(q ~= p), found = true; break, end
        t = t/2;
    end
    if ~found, break, end                       % no better point along this direction
    gq = jacobian(res, q, rq).'*rq;  runs = runs + n;
    s = q - p;  v = gq - g;  sv = s.'*v;
    if sv > 1e-12
        E = eye(n) - (s*v.')/sv;
        H = E*H*E.' + (s*s.')/sv;
    end
    p = q;  f = fq;  g = gq;
end
end
