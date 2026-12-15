function f = sum_squares(r)
% SUM_SQUARES  Sum of squared residuals; Inf when the curve was impossible.
f = r.'*r;
if ~isfinite(f), f = Inf; end
end
