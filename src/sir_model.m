function [infected, new] = sir_model(beta, gamma, i0, days)
% SIR_MODEL  Solve the SIR equations with Runge-Kutta 4, step 0.25 day.
%   s' = -beta*s*i,   i' = beta*s*i - gamma*i,   i(0) = i0,   s(0) = 1 - i0
% s and i are shares of the population.
%   infected(d) = i at the end of day d
%   new(d)      = s(d-1) - s(d), the share newly infected during day d
h = 0.25;  steps = 4;
i = i0;  s = 1 - i0;
infected = zeros(days, 1);  new = zeros(days, 1);
for d = 1:days
    s_before = s;
    for k = 1:steps
        a1 = beta*s*i;               b1 = a1 - gamma*i;
        s2 = s - h/2*a1;  i2 = i + h/2*b1;
        a2 = beta*s2*i2;             b2 = a2 - gamma*i2;
        s3 = s - h/2*a2;  i3 = i + h/2*b2;
        a3 = beta*s3*i3;             b3 = a3 - gamma*i3;
        s4 = s - h*a3;    i4 = i + h*b3;
        a4 = beta*s4*i4;             b4 = a4 - gamma*i4;
        s = s - h/6*(a1 + 2*a2 + 2*a3 + a4);
        i = i + h/6*(b1 + 2*b2 + 2*b3 + b4);
    end
    infected(d) = i;
    new(d) = s_before - s;
end
end
