function experiment1(cfg, fid)
% EXPERIMENT1  Does each solver reach the best fit?
% Simulated outbreaks, many starting guesses, raw counts against log counts.
e = cfg.e1;  [names, solvers] = solver_list();
opts = cfg.opts;  opts.lower = [0; -Inf];            % beta >= 0 (not used by Gauss-Newton)
z = standard_normal(cfg.seed, max(e.days), e.datasets);
[B, G] = meshgrid(e.beta0, e.gamma0);
starts = [B(:) G(:)].';  ns = size(starts, 2);
truth = [cfg.beta; cfg.gamma];
scales = {'Raw', 'Log'};  nL = numel(e.days);
rate = zeros(3, nL, 2);  cost = NaN(3, nL, 2);  spread = zeros(nL, 2);

say(fid, '## Experiment 1: does the solver reach the best fit?\n\n');
for c = 1:2
    for a = 1:nL
        L = e.days(a);  ok = zeros(3, 1);  runs_ok = cell(3, 1);  best_beta = zeros(e.datasets, 1);
        for k = 1:e.datasets
            y = sir_model(cfg.beta, cfg.gamma, cfg.i0, L).*exp(e.noise*z(1:L, k));
            res = @(p) residual_infected(p, y, cfg.i0, c == 2, 1, []);
            F = Inf(3, ns);  N = zeros(3, ns);
            for m = 1:3
                for j = 1:ns
                    [p, f, ~, nr] = solvers{m}(res, starts(:, j), opts);
                    if p(1) < 0, f = Inf; end        % a negative infection rate is impossible
                    F(m, j) = f;  N(m, j) = nr;
                end
            end
            [p, f] = levenberg_marquardt(res, truth, opts);   % reference fit
            lowest = min([F(:); f]);  best_beta(k) = p(1);
            good = F <= lowest*(1 + cfg.success);
            for m = 1:3
                ok(m) = ok(m) + sum(good(m, :));
                runs_ok{m} = [runs_ok{m} N(m, good(m, :))];
            end
        end
        rate(:, a, c) = 100*ok/(ns*e.datasets);
        for m = 1:3
            if ~isempty(runs_ok{m}), cost(m, a, c) = median(runs_ok{m}); end
        end
        spread(a, :) = [min(best_beta) max(best_beta)];
        fprintf('  Experiment 1: %s counts, %d days done\n', scales{c}, L);
        if exist('OCTAVE_VERSION', 'builtin'), fflush(stdout); end
    end
end
say(fid, 'Each cell: success rate, then the median number of model runs of the successful fits.\n');
say(fid, '%d datasets x %d starting guesses.\n\n', e.datasets, ns);
say(fid, '| Solver |');
for c = 1:2, for a = 1:nL, say(fid, ' %s, %d days |', scales{c}, e.days(a)); end, end
say(fid, '\n|---|---|---|---|---|---|---|\n');
for m = 1:3
    say(fid, '| %s |', names{m});
    for c = 1:2, for a = 1:nL, say(fid, ' %.0f%% (%.0f) |', rate(m, a, c), cost(m, a, c)); end, end
    say(fid, '\n');
end
say(fid, '\nBest-fit beta on log counts (true value 0.5):');
for a = 1:nL, say(fid, ' %d days: %.2f to %.2f.', e.days(a), spread(a, 1), spread(a, 2)); end
say(fid, '\n\n');

fig = figure('Visible', 'off', 'Color', 'w');
col = [.45 .45 .45; .11 .31 .85; .71 .33 .04];
for c = 1:2
    axes('Position', [0.13 + 0.47*(c - 1), 0.19, 0.38, 0.70]); %#ok<LAXES>
    h = bar(rate(:, :, c).');
    for m = 1:3, set(h(m), 'FaceColor', col(m, :), 'EdgeColor', 'none'); end
    set(gca, 'XTickLabel', cellstr(num2str(e.days(:))), 'FontSize', 8);
    ylim([0 140]); set(gca, 'YTick', 0:25:100);
    xlabel('Days of data'); title([scales{c} ' counts'], 'FontWeight', 'normal'); box off
    if c == 1
        ylabel('Success rate (%)');
        lg = legend(names, 'Location', 'northeast', 'FontSize', 6); legend boxoff
        try, lg.ItemTokenSize = [10 6]; catch, end   % shorter colour boxes, clear of the axis
    end
end
save_figure(fig, cfg.figures, 'experiment1', 3.5, 2.3);
end
