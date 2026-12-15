function u = uniform_numbers(seed, rows, cols)
% UNIFORM_NUMBERS  Uniform random numbers from the Mersenne Twister generator.
rng(seed, 'twister');
u = rand(rows, cols);
end
