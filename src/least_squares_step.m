function d = least_squares_step(J, r, mu)
% LEAST_SQUARES_STEP  Minimise ||J*d + r||^2 + mu*||d||^2 with a QR factorization.
% mu = 0 gives the Gauss-Newton step, mu > 0 the Levenberg-Marquardt step.
n = size(J, 2);
if mu > 0, J = [J; sqrt(mu)*eye(n)];  r = [r; zeros(n, 1)]; end
[Q, R] = qr(J, 0);
D = abs(diag(R));
if any(D <= eps*max(D)*size(J, 1))
    d = -pinv(J)*r;             % columns (almost) dependent: smallest possible step
else
    d = -(R\(Q.'*r));
end
end
