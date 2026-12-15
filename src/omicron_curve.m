function m = omicron_curve(z, days)
% OMICRON_CURVE  New cases per day predicted by the fit z.
[~, new] = sir_model(z.beta, z.gamma, z.I0/z.K, days);
m = z.K*new;
end
