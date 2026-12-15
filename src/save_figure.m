function save_figure(fig, folder, name, width, height)
% SAVE_FIGURE  Save as PDF (for LaTeX) and PNG (to look at). Sizes in inches.
ax = findobj(fig, 'Type', 'axes', '-not', 'Tag', 'legend');
if numel(ax) == 1, set(ax, 'Position', [0.17 0.19 0.79 0.76]); end
set(fig, 'PaperUnits', 'inches', 'PaperSize', [width height], ...
         'PaperPosition', [0 0 width height]);
print(fig, fullfile(folder, [name '.pdf']), '-dpdf');
print(fig, fullfile(folder, [name '.png']), '-dpng', '-r200');
close(fig);
end
