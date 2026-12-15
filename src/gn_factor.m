function rho = gn_factor(y, z, gamma)
% GN_FACTOR  Gauss-Newton convergence factor at the best fit.
%   Close to the best fit, one full step turns the error e into about -(J'*J)\(S*e), where
%   S = sum over days of r(k) * (second derivatives of r(k)).
%   The factor is the largest |eigenvalue| of (J'*J)\S.
%   Below 1: converges nearby. Above 1: pushed away from the best fit.
res = @(p) residual_newcases(p, y, gamma);
p = z.p;  n = numel(p);  h = 1e-4;  E = h*eye(n);  r = res(p);
J = zeros(numel(y), n);  S = zeros(n);
for a = 1:n
    J(:, a) = (res(p + E(:, a)) - res(p - E(:, a)))/(2*h);
    for b = 1:n
        S(a, b) = r.'*(res(p + E(:, a) + E(:, b)) - res(p + E(:, a) - E(:, b)) ...
                     - res(p - E(:, a) + E(:, b)) + res(p - E(:, a) - E(:, b)))/(4*h^2);
    end
end
rho = max(abs(eig((J.'*J)\S)));
end
