function P = omicron_starts(y1, gamma)
% OMICRON_STARTS  Starting guesses, one per column: 81 (gamma free) or 27 (gamma fixed).
if isempty(gamma), g0 = [0.1 0.3 0.8]; else, g0 = NaN; end
P = [];
for b = [0.4 0.8 1.5]
    for c = [0.5 2 8]
        for K = [1e5 1e6 1e7]
            for g = g0
                q = [b; c*y1; K; g];
                P = [P log(q(~isnan(q)))]; %#ok<AGROW>
            end
        end
    end
end
end
