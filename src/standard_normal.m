function z = standard_normal(seed, rows, cols)
% STANDARD_NORMAL  Repeatable normal random numbers (Box-Muller formula).
% The seed is set on every call, so each experiment can be repeated on its own.
u = uniform_numbers(seed, rows*cols, 2);
z = reshape(sqrt(-2*log(1 - u(:, 1))).*cos(2*pi*u(:, 2)), rows, cols);
end
