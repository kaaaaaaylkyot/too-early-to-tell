function experiment3(cfg, fid)
% EXPERIMENT3  Does it happen in real life? Philippine Omicron wave, 2021-2022.
e = cfg.e3;  opts = cfg.opts;  gfix = e.gamma_fix;  W = e.windows;  nW = numel(W);
[names, solvers] = solver_list();
[new, dates, first] = load_omicron(cfg);
y = new(first:first+e.ndays-1);
avg = zeros(e.ndays, 1);
for k = 1:e.ndays, avg(k) = mean(new(first+k-7:first+k-1)); end
[peak, day] = max(y);
say(fid, '## Experiment 3: Philippine Omicron wave\n\n');
say(fid, 'Day 1 = %s. Reported cases in %d days: %d. Highest day: day %d with %d.\n\n', ...
    dates{first}, e.ndays, sum(y), day, peak);

% ---- A, B, C: fits to longer and longer data
A = cell(nW, 1);  B = A;
heading = {'A. All four unknowns free', sprintf('B. With the fix (gamma = %g)', gfix), ...
           'C. Check: 7-day average, all free'};
for v = 1:3
    say(fid, '### %s\n\n| Days | beta | gamma | beta-gamma | beta/gamma | K | Fit error (RMSE of logs) | Smallest singular value | Condition number |\n', heading{v});
    say(fid, '|---|---|---|---|---|---|---|---|---|\n');
    for a = 1:nW
        if v == 3, data = avg; else, data = y; end
        if v == 2, g = gfix; else, g = []; end
        z = best_fit(data(1:W(a)), g, opts);
        if v == 1, A{a} = z; elseif v == 2, B{a} = z; end
        say(fid, '| %d | %.2f | %.2f | %.2f | %.2f | %.3g | %.3f | %.2g | %.3g |\n', W(a), z.beta, z.gamma, ...
            z.beta - z.gamma, z.beta/z.gamma, z.K, z.rmse, z.smin, z.cond);
    end
    say(fid, '\n');
end

% ---- D: hold gamma at many values
say(fid, '### D. Many gammas fit the early data equally well\n\n');
say(fid, '| gamma held at | beta, 14 days | Fit error, 14 days | beta, %d days | Fit error, %d days |\n|---|---|---|---|---|\n', W(end), W(end));
for g = [0.05 0.1 0.2 0.33 0.5 0.75 1]
    z1 = best_fit(y(1:14), g, opts);  z2 = best_fit(y(1:W(end)), g, opts);
    say(fid, '| %g | %.2f | %.4f | %.2f | %.4f |\n', g, z1.beta, z1.rmse, z2.beta, z2.rmse);
end

% ---- E: forecast
say(fid, '\n### E. Forecast of the next 7 days\n\n');
say(fid, '| Fitted on days | Actual cases | All free | Error | With the fix | Error |\n|---|---|---|---|---|---|\n');
for a = 1:nW
    L = W(a);
    if L + 7 > e.ndays, continue, end
    actual = sum(y(L+1:L+7));
    f1 = omicron_curve(A{a}, L+7);  f1 = sum(f1(L+1:end));
    f2 = omicron_curve(B{a}, L+7);  f2 = sum(f2(L+1:end));
    say(fid, '| 1-%d | %d | %.0f | %+.0f%% | %.0f | %+.0f%% |\n', L, actual, ...
        f1, 100*(f1/actual - 1), f2, 100*(f2/actual - 1));
end

% ---- F: the three solvers, and why Gauss-Newton fails
say(fid, '\n### F. Solver success on the real data\n\n');
say(fid, 'Success rate, then median model runs of the successful fits.\n\n');
say(fid, '| Days | Version | %s | %s | %s | Gauss-Newton factor |\n|---|---|---|---|---|---|\n', names{:});
label = {'All free', 'With the fix'};
for L = e.solver_windows
    for v = 1:2
        if v == 1, g = []; else, g = gfix; end
        res = @(p) residual_newcases(p, y(1:L), g);
        P = omicron_starts(y(1), g);  ns = size(P, 2);  F = Inf(3, ns);  N = zeros(3, ns);
        for m = 1:3
            for j = 1:ns, [~, F(m, j), ~, N(m, j)] = solvers{m}(res, P(:, j), opts); end
        end
        good = F <= min(F(:))*(1 + cfg.success);
        say(fid, '| %d | %s |', L, label{v});
        for m = 1:3
            if any(good(m, :))
                say(fid, ' %.0f%% (%.0f) |', 100*mean(good(m, :)), median(N(m, good(m, :))));
            else
                say(fid, ' 0%% |');
            end
        end
        say(fid, ' %.3g |\n', gn_factor(y(1:L), best_fit(y(1:L), g, opts), g));
    end
end
say(fid, '\nFactor below 1: Gauss-Newton converges near the best fit. Above 1: it is pushed away.\n\n');

% ---- G: start date
say(fid, '### G. Does the start date matter? (all free)\n\n');
long = W(end) - 2*(W(end) == 63);                    % 61 days, so every case ends by 4 March
say(fid, '| First day | beta, 14 days | gamma, 14 days | beta, 28 days | gamma, 28 days | beta, %d days | gamma, %d days |\n|---|---|---|---|---|---|---|\n', long, long);
for shift = [-1 0 1 2 4]
    say(fid, '| %s |', dates{first+shift});
    for L = [14 28 long]
        z = best_fit(new(first+shift:first+shift+L-1), [], opts);
        say(fid, ' %.2f | %.2f |', z.beta, z.gamma);
    end
    say(fid, '\n');
end
say(fid, '\n');

% ---- figure
t = (1:e.ndays).';  fig = figure('Visible', 'off', 'Color', 'w');
axes('Position', [0.08 0.18 0.39 0.77]);
semilogy(t, y, '.', 'Color', [.5 .5 .5], 'MarkerSize', 7); hold on
text_legend = {'Reported new cases'};
col = [.71 .33 .04; .06 .46 .43; .11 .31 .85];  style = {'--', '-.', '-'};  c = 0;
for L = [14 28 63]
    a = find(W == L);  c = c + 1;
    if isempty(a), continue, end
    semilogy(t, omicron_curve(A{a}, e.ndays), style{c}, 'Color', col(c, :), 'LineWidth', 1.3);
    text_legend{end+1} = sprintf('Fit to days 1-%d', L); %#ok<AGROW>
end
xlabel(sprintf('Day (1 = %s)', datestr(datenum(e.start), 'dd mmm yyyy'))); ylabel('New cases per day');
ylim([80 3e6]); xlim([0 65]); legend(text_legend, 'Location', 'northeast', 'FontSize', 7); legend boxoff
box off; set(gca, 'FontSize', 8);
axes('Position', [0.58 0.18 0.39 0.77]);
bA = cellfun(@(z) z.beta, A);  bB = cellfun(@(z) z.beta, B);  gA = cellfun(@(z) z.gamma, A);
plot(W, bA, 'o-', 'Color', col(3, :), 'LineWidth', 1.3, 'MarkerSize', 4); hold on
plot(W, bB, 's--', 'Color', col(1, :), 'LineWidth', 1.3, 'MarkerSize', 4);
plot(W, bA - gA, '^:', 'Color', col(2, :), 'LineWidth', 1.3, 'MarkerSize', 4);
xlabel('Days of data used'); ylabel('Estimated rate (per day)'); ylim([0 1.5]); xlim([5 65]);
legend({'\beta, \gamma free', sprintf('\\beta, \\gamma fixed at %g', gfix), '\beta - \gamma, \gamma free'}, ...
       'Location', 'northeast', 'FontSize', 7); legend boxoff
box off; set(gca, 'FontSize', 8);
save_figure(fig, cfg.figures, 'omicron', 7, 2.6);
end
