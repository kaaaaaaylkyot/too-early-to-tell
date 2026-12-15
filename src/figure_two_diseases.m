function figure_two_diseases(cfg, fid)
% FIGURE_TWO_DISEASES  Two very different outbreaks that look the same early on.
t = (1:60).';
A = sir_model(0.5, 0.2, cfg.i0, 60);
B = sir_model(0.8, 0.5, cfg.i0, 60);
gap = 100*max(abs(A(1:15) - B(1:15))./A(1:15));
say(fid, '## Two diseases that look the same\n\n');
say(fid, 'A: beta 0.5, gamma 0.2. B: beta 0.8, gamma 0.5. Largest difference in days 1-15: %.1f%%.\n\n', gap);
fig = figure('Visible', 'off', 'Color', 'w');
semilogy(t, 1e4*A, '-', 'Color', [.11 .31 .85], 'LineWidth', 1.4); hold on
semilogy(t, 1e4*B, '--', 'Color', [.71 .33 .04], 'LineWidth', 1.4);
semilogy([15 15], [1 1e4], ':', 'Color', [.4 .4 .4]);
xlabel('Day of outbreak'); ylabel('Infected per 10,000 people');
ylim([1 1e4]); xlim([0 60]);
legend({'\beta = 0.5, \gamma = 0.2', '\beta = 0.8, \gamma = 0.5', 'day 15'}, 'Location', 'south', 'FontSize', 7);
legend boxoff; box off; set(gca, 'FontSize', 8);
save_figure(fig, cfg.figures, 'two_diseases', 3.4, 2.3);
end
