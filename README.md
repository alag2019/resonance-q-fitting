# Resonance fitting and Q extraction

Find resonance dips in a measured or simulated spectrum and extract Q, extinction and propagation loss.

![Output of the example](example.png)

## Background

The width of a dip gives the loaded Q. For a ring with one bus, Q and depth together separate the loss inside the ring from the coupling, once it is known whether the ring is under- or overcoupled. Lorentzian and Fano shapes with a sloping baseline are fitted.

## Requirements

- Tested with MATLAB R2024b (24.2) on Windows 11. No toolbox is needed.
- Everything else is in this repository.

## How to run

1. Download this repository and open it as the current folder in MATLAB.
2. Type:

```matlab
test_tool      % checks the installation, prints PASS
run_example    % runs the example and draws the figure
```

Pass wavelength and linear transmission (not dB) to `find_dips` and `fit_resonance`, then `ring_loss`. The example uses a synthetic noisy spectrum.

## Files

| File | Content |
|---|---|
| `example.png` | figure made by the example |
| `find_dips.m` | Indices of dips at least 'depth' below the median, 'sep' points apart. |
| `fit_resonance.m` | Fit one Lorentzian or Fano line with a linear baseline. |
| `ring_loss.m` | Split the loaded Q of an all-pass ring into intrinsic and coupling Q. |
| `run_example.m` | example |
| `test_tool.m` | automatic checks |

## Functions: inputs and outputs

```text
i = find_dips(T,depth,sep)
  FIND_DIPS  Indices of dips at least 'depth' below the median, 'sep' points apart.

s = fit_resonance(x,T)
  FIT_RESONANCE  Fit one Lorentzian or Fano line with a linear baseline.
     x wavelength or frequency, T measured power transmission or reflection.
     Model: T = b0 + b1*(x-mean) + (A + F*e)/(1+e^2), e = 2*(x-x0)/w.
     s: x0, fwhm, Q = x0/fwhm, A (negative for a dip), F (asymmetry), baseline at
     x0, extremum-to-baseline ratio Tmin (symmetric part), rms error, fitted curve.

r = ring_loss(s,ng,regime)
  RING_LOSS  Split the loaded Q of an all-pass ring into intrinsic and coupling Q.
     s from fit_resonance (x = wavelength in um), ng group index,
     regime 'under' (intrinsic loss dominates) or 'over' (coupling dominates).
     A single power spectrum cannot tell the two regimes apart: use a gap series.
```

## Checks

Recovers known Fano parameters; recovers the loss of an exact ring spectrum in both coupling regimes; finds all dips.

## Limits

Isolated resonances. Split resonances need a two-line model. No measured data are included.

## Origin

- Author: G. Alagappan
- Original codes: 2017-11-06 to 2023
- Rewritten, documented and tested as a stand-alone tool in December 2026.

## Authors and dates

Author: G. Alagappan. Original codes 2017-11-06 to 2023; rewritten or packaged in December 2026.

## Please cite

No paper was found that describes exactly this code. If you use it, please cite this repository and, where it fits, the related work:

- D. A. Kalashnikov, G. Alagappan, T. Hu, N. Lim, V. Leong, C. E. Png, and L. A. Krivitsky, "Tuning of Silicon Nitride Micro-Cavities by Controlled Nanolayer Deposition", Scientific Reports 12, 15074 (2022). https://doi.org/10.1038/s41598-022-19255-9

## Licence

No licence has been chosen yet. Please ask the author before you reuse or redistribute this code.
