# Official numbers

## Two diseases that look the same

A: beta 0.5, gamma 0.2. B: beta 0.8, gamma 0.5. Largest difference in days 1-15: 3.5%.

## Experiment 1: does the solver reach the best fit?

Each cell: success rate, then the median number of model runs of the successful fits.
20 datasets x 100 starting guesses.

| Solver | Raw, 20 days | Raw, 40 days | Raw, 60 days | Log, 20 days | Log, 40 days | Log, 60 days |
|---|---|---|---|---|---|---|
| Gauss-Newton | 22% (34) | 14% (28) | 17% (28) | 52% (25) | 56% (22) | 54% (22) |
| Levenberg-Marquardt | 100% (56) | 87% (53) | 89% (54) | 99% (29) | 98% (22) | 98% (27) |
| BFGS | 37% (97) | 49% (92) | 48% (104) | 100% (150) | 100% (118) | 100% (111) |

Best-fit beta on log counts (true value 0.5): 20 days: 0.00 to 0.80. 40 days: 0.50 to 0.50. 60 days: 0.50 to 0.50.

## Experiment 2: can we trust the best fit?

Error in beta (true value 0.5), 300 datasets per case. Impossible: beta = 0 or gamma <= 0.

### Noise 1%

| Days | Smallest singular value | Condition number | Predicted | Measured | With the fix | Impossible fits |
|---|---|---|---|---|---|---|
| 10 | 0.00703 | 3.94e+03 | 1 | 0.74 | 0.059 | 46% |
| 15 | 0.0472 | 1.05e+03 | 0.15 | 0.14 | 0.052 | 13% |
| 20 | 0.254 | 289 | 0.028 | 0.029 | 0.022 | 0% |
| 25 | 1.14 | 82.4 | 0.0063 | 0.0056 | 0.0056 | 0% |
| 30 | 3.82 | 27.1 | 0.0019 | 0.0018 | 0.0019 | 0% |
| 35 | 8.77 | 11.9 | 0.00084 | 0.0008 | 0.00081 | 0% |
| 40 | 15.1 | 6.95 | 0.00049 | 0.00049 | 0.00048 | 0% |

### Noise 5%

| Days | Smallest singular value | Condition number | Predicted | Measured | With the fix | Impossible fits |
|---|---|---|---|---|---|---|
| 10 | 0.00703 | 3.94e+03 | 5 | 0.74 | 0.059 | 52% |
| 15 | 0.0472 | 1.05e+03 | 0.75 | 0.71 | 0.059 | 42% |
| 20 | 0.254 | 289 | 0.14 | 0.14 | 0.049 | 14% |
| 25 | 1.14 | 82.4 | 0.031 | 0.028 | 0.023 | 0% |
| 30 | 3.82 | 27.1 | 0.0095 | 0.0091 | 0.0094 | 0% |
| 35 | 8.77 | 11.9 | 0.0042 | 0.004 | 0.0043 | 0% |
| 40 | 15.1 | 6.95 | 0.0024 | 0.0024 | 0.0024 | 0% |

### Noise 10%

| Days | Smallest singular value | Condition number | Predicted | Measured | With the fix | Impossible fits |
|---|---|---|---|---|---|---|
| 10 | 0.00703 | 3.94e+03 | 10 | 0.74 | 0.059 | 53% |
| 15 | 0.0472 | 1.05e+03 | 1.5 | 0.74 | 0.059 | 47% |
| 20 | 0.254 | 289 | 0.28 | 0.29 | 0.056 | 30% |
| 25 | 1.14 | 82.4 | 0.063 | 0.058 | 0.034 | 0% |
| 30 | 3.82 | 27.1 | 0.019 | 0.018 | 0.017 | 0% |
| 35 | 8.77 | 11.9 | 0.0084 | 0.0081 | 0.0084 | 0% |
| 40 | 15.1 | 6.95 | 0.0049 | 0.0048 | 0.0048 | 0% |

## Experiment 3: Philippine Omicron wave

Day 1 = 12/28/21. Reported cases in 63 days: 823205. Highest day: day 19 with 38867.

### A. All four unknowns free

| Days | beta | gamma | beta-gamma | beta/gamma | K | Fit error (RMSE of logs) | Smallest singular value | Condition number |
|---|---|---|---|---|---|---|---|---|
| 10 | 1.24 | 0.79 | 0.45 | 1.57 | 2.55e+05 | 0.301 | 2.3e-05 | 1.03e+06 |
| 14 | 1.14 | 0.73 | 0.41 | 1.57 | 5.61e+05 | 0.260 | 0.00035 | 8.79e+04 |
| 21 | 0.80 | 0.44 | 0.36 | 1.83 | 7.04e+05 | 0.263 | 0.004 | 6.65e+03 |
| 28 | 0.60 | 0.30 | 0.31 | 2.03 | 8.7e+05 | 0.332 | 0.017 | 1.62e+03 |
| 42 | 0.42 | 0.17 | 0.24 | 2.43 | 9.43e+05 | 0.385 | 0.096 | 324 |
| 63 | 0.31 | 0.10 | 0.21 | 3.14 | 8.76e+05 | 0.392 | 0.38 | 103 |

### B. With the fix (gamma = 0.2)

| Days | beta | gamma | beta-gamma | beta/gamma | K | Fit error (RMSE of logs) | Smallest singular value | Condition number |
|---|---|---|---|---|---|---|---|---|
| 10 | 0.65 | 0.20 | 0.45 | 3.24 | 1.7e+05 | 0.301 | 0.34 | 34.3 |
| 14 | 0.61 | 0.20 | 0.41 | 3.07 | 3.77e+05 | 0.260 | 0.75 | 20.5 |
| 21 | 0.56 | 0.20 | 0.36 | 2.81 | 5.75e+05 | 0.265 | 1.5 | 11.7 |
| 28 | 0.51 | 0.20 | 0.31 | 2.53 | 7.88e+05 | 0.333 | 1.8 | 12.1 |
| 42 | 0.44 | 0.20 | 0.24 | 2.22 | 9.79e+05 | 0.386 | 2.2 | 14.2 |
| 63 | 0.40 | 0.20 | 0.20 | 2.00 | 1.01e+06 | 0.432 | 2.6 | 18 |

### C. Check: 7-day average, all free

| Days | beta | gamma | beta-gamma | beta/gamma | K | Fit error (RMSE of logs) | Smallest singular value | Condition number |
|---|---|---|---|---|---|---|---|---|
| 10 | 1.25 | 0.80 | 0.45 | 1.57 | 1.18e+05 | 0.089 | 1.6e-05 | 1.47e+06 |
| 14 | 1.13 | 0.72 | 0.41 | 1.56 | 3.92e+05 | 0.096 | 5.3e-05 | 6.45e+05 |
| 21 | 0.87 | 0.49 | 0.37 | 1.75 | 5.91e+05 | 0.120 | 0.0019 | 1.74e+04 |
| 28 | 0.67 | 0.34 | 0.33 | 1.95 | 7.99e+05 | 0.218 | 0.012 | 2.69e+03 |
| 42 | 0.46 | 0.20 | 0.26 | 2.33 | 9.75e+05 | 0.344 | 0.088 | 418 |
| 63 | 0.33 | 0.11 | 0.22 | 3.02 | 9.28e+05 | 0.363 | 0.4 | 109 |

### D. Many gammas fit the early data equally well

| gamma held at | beta, 14 days | Fit error, 14 days | beta, 63 days | Fit error, 63 days |
|---|---|---|---|---|
| 0.05 | 0.46 | 0.2598 | 0.24 | 0.4223 |
| 0.1 | 0.51 | 0.2597 | 0.31 | 0.3922 |
| 0.2 | 0.61 | 0.2597 | 0.40 | 0.4321 |
| 0.33 | 0.74 | 0.2596 | 0.51 | 0.4797 |
| 0.5 | 0.91 | 0.2596 | 0.67 | 0.5097 |
| 0.75 | 1.16 | 0.2596 | 0.91 | 0.5294 |
| 1 | 1.41 | 0.2596 | 1.15 | 0.5390 |

### E. Forecast of the next 7 days

| Fitted on days | Actual cases | All free | Error | With the fix | Error |
|---|---|---|---|---|---|
| 1-10 | 203492 | 89379 | -56% | 88863 | -56% |
| 1-14 | 243844 | 157593 | -35% | 154832 | -37% |
| 1-21 | 199682 | 92020 | -54% | 92319 | -54% |
| 1-28 | 118146 | 57596 | -51% | 58751 | -50% |
| 1-42 | 23555 | 17614 | -25% | 17079 | -27% |

### F. Solver success on the real data

Success rate, then median model runs of the successful fits.

| Days | Version | Gauss-Newton | Levenberg-Marquardt | BFGS | Gauss-Newton factor |
|---|---|---|---|---|---|
| 14 | All free | 0% | 100% (228) | 96% (1040) | 1.73e+03 |
| 14 | With the fix | 56% (93) | 100% (61) | 100% (308) | 0.0169 |
| 28 | All free | 0% | 100% (114) | 90% (416) | 500 |
| 28 | With the fix | 48% (61) | 100% (66) | 96% (196) | 0.118 |
| 63 | All free | 0% | 96% (154) | 80% (319) | 22.3 |
| 63 | With the fix | 48% (45) | 100% (54) | 96% (194) | 0.0908 |

Factor below 1: Gauss-Newton converges near the best fit. Above 1: it is pushed away.

### G. Does the start date matter? (all free)

| First day | beta, 14 days | gamma, 14 days | beta, 28 days | gamma, 28 days | beta, 61 days | gamma, 61 days |
|---|---|---|---|---|---|---|
| 12/27/21 | 1.25 | 0.78 | 0.66 | 0.32 | 0.34 | 0.11 |
| 12/28/21 | 1.14 | 0.73 | 0.60 | 0.30 | 0.32 | 0.10 |
| 12/29/21 | 0.38 | 0.00 | 0.57 | 0.28 | 0.30 | 0.10 |
| 12/30/21 | 0.36 | 0.00 | 0.53 | 0.27 | 0.29 | 0.09 |
| 1/1/22 | 0.78 | 0.43 | 0.47 | 0.22 | 0.27 | 0.08 |

