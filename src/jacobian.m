function J = jacobian(res, p, r)
% JACOBIAN  Forward differences: column j = change of the residual when p(j) changes.
h = 1e-6;  n = numel(p);
J = zeros(numel(r), n);
for j = 1:n
    q = p;  q(j) = q(j) + h;
    J(:, j) = (res(q) - r)/h;
end
end
