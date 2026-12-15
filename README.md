# Too Early to Tell: When Good Solvers Give Wrong Answers in Epidemic Fitting

MATH 176 Numerical Analysis I mini-project, UP Mindanao.

Group 14: Keille P. Baluyot, Zanea Freances Basan, Blessy Angelic Bariñan

We fit an SIR outbreak model by nonlinear least squares with Gauss-Newton (baseline),
Levenberg-Marquardt and BFGS. We test when a solver fails, when the data is too early to
trust the answer, and when the model is too simple, ending with the Philippine Omicron wave.

## How to reproduce our results

1. Open this folder in MATLAB (R2016b or newer). No toolboxes are needed.
2. Type `quick_test` in the Command Window. This is a small check.
3. Type `run`. This is the full version. It makes every number, table and figure in the report.

Output: `results/NUMBERS.md` (all tables) and `figures/` (PDF and PNG).
Random seed: 176. Compare your output with `results/EXPECTED_NUMBERS.md`.

## Files

| File | What it does |
|---|---|
| `run.m`, `quick_test.m`, `main.m` | Full run, short check, and the script both of them use |
| `src/project_settings.m` | Every parameter, in one place |
| `src/sir_model.m` | SIR equations, solved with Runge-Kutta 4 |
| `src/rate_limit.m` | Keeps the rates where Runge-Kutta 4 is stable |
| `src/gauss_newton.m`, `levenberg_marquardt.m`, `bfgs.m` | The three solvers, written from scratch |
| `src/least_squares_step.m`, `jacobian.m` | QR least-squares step; forward-difference Jacobian |
| `src/gn_factor.m` | Gauss-Newton convergence factor at the best fit |
| `src/experiment1.m`, `experiment2.m`, `experiment3.m` | The three experiments |
| `src/load_omicron.m` | Turns the running totals into new cases per day |
| `data/jhu_philippines_confirmed.csv` | Header and Philippines row of the JHU file, unchanged |

## Data

COVID-19 Data Repository by the Center for Systems Science and Engineering (CSSE) at Johns Hopkins
University, https://github.com/CSSEGISandData/COVID-19, licence CC BY 4.0, file
`time_series_covid19_confirmed_global.csv`. Our change: we kept only the Philippines.
Citation: E. Dong, H. Du, L. Gardner, Lancet Infect. Dis. 20(5), 533-534 (2020),
doi:10.1016/S1473-3099(20)30120-1.

## Use of AI

We used Claude, an AI assistant by Anthropic, solely for debugging purposes, to help identify and resolve errors in our MATLAB code. 
All project planning, code writing, experimentation, and report preparation were done by us. We ran all experiments in MATLAB ourselves, 
and the numbers and figures in our report come from our own run.
