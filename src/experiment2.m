function experiment2(cfg, fid)
% EXPERIMENT2  Can we trust the best fit? Log counts, Levenberg-Marquardt.
% We compare the error predicted by the Jacobian with the error we measure,
% with and without the fix (extra knowledge about gamma).
e = cfg.e2;  truth = [cfg.beta; cfg.gamma];
opts = cfg.opts;  opts.lower = [0; -Inf];
z = standard_normal(cfg.seed, max(e.days), e.datasets);
nL = numel(e.days);  nS = numel(e.noise);
smin = zeros(nL, 1);  kappa = zeros(nL, 1);
pred = zeros(nL, nS);  meas = pred;  fixed = pred;  bad = pred;
for a = 1:nL
    L = e.days(a);
    clean = sir_model(cfg.beta, cfg.gamma, cfg.i0, L);
    % Jacobian of log(infected) at the true rates (central differences)
    h = 1e-5;  J = zeros(L, 2);
    for j = 1:2
        dp = zeros(2, 1);  dp(j) = h;
        J(:, j) = (residual_infected(truth + dp, clean, cfg.i0, true, 1, []) ...
                 - residual_infected(truth - dp, clean, cfg.i0, true, 1, []))/(2*h);
    end
    sv = svd(J);  smin(a) = sv(2);  kappa(a) = sv(1)/sv(2);
    C = inv(J.'*J);                                  % covariance of the fit / noise^2
    for b = 1:nS
        s = e.noise(b);  err = zeros(e.datasets, 2);  impossible = 0;
        pred(a, b) = s*sqrt(C(1, 1));
        for k = 1:e.datasets
            y = clean.*exp(s*z(1:L, k));
            p = levenberg_marquardt(@(p) residual_infected(p, y, cfg.i0, true, s, []), truth, opts);
            q = levenberg_marquardt(@(p) residual_infected(p, y, cfg.i0, true, s, e.prior), truth, opts);
            err(k, :) = abs([p(1) q(1)] - cfg.beta);
            impossible = impossible + (p(1) < 1e-3 || p(2) <= 0);
        end
        % 1.4826 x median absolute error = standard deviation for normal errors,
        % but a few wild fits cannot spoil it
        meas(a, b)  = 1.4826*median(err(:, 1));
        fixed(a, b) = 1.4826*median(err(:, 2));
        bad(a, b)   = 100*impossible/e.datasets;
    end
    fprintf('  Experiment 2: %d days done\n', L);
    if exist('OCTAVE_VERSION', 'builtin'), fflush(stdout); end
end
say(fid, '## Experiment 2: can we trust the best fit?\n\n');
say(fid, 'Error in beta (true value 0.5), %d datasets per case. Impossible: beta = 0 or gamma <= 0.\n\n', e.datasets);
for b = 1:nS
    say(fid, '### Noise %g%%\n\n', 100*e.noise(b));
    say(fid, '| Days | Smallest singular value | Condition number | Predicted | Measured | With the fix | Impossible fits |\n');
    say(fid, '|---|---|---|---|---|---|---|\n');
    for a = 1:nL
        say(fid, '| %d | %.3g | %.3g | %.2g | %.2g | %.2g | %.0f%% |\n', e.days(a), smin(a), kappa(a), ...
            pred(a, b), meas(a, b), fixed(a, b), bad(a, b));
    end
    say(fid, '\n');
end
fig = figure('Visible', 'off', 'Color', 'w');  b = 2;    % plot the 5% noise case
semilogy(e.days, pred(:, b), '--', 'Color', [.4 .4 .4], 'LineWidth', 1.2); hold on
semilogy(e.days, meas(:, b), 'o-', 'Color', [.11 .31 .85], 'LineWidth', 1.3, 'MarkerSize', 4);
semilogy(e.days, fixed(:, b), 's-', 'Color', [.71 .33 .04], 'LineWidth', 1.3, 'MarkerSize', 4);
xlabel('Days of data'); ylabel('Error in \beta'); ylim([1e-3 100]);
legend({'Predicted', 'Measured', 'Measured, with the fix'}, 'Location', 'northeast', 'FontSize', 7); legend boxoff
box off; set(gca, 'FontSize', 8);
save_figure(fig, cfg.figures, 'experiment2', 3.4, 2.3);
end
