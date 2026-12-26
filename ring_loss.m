function r = ring_loss(s,ng,regime)
%RING_LOSS  Split the loaded Q of an all-pass ring into intrinsic and coupling Q.
%   s from fit_resonance (x = wavelength in um), ng group index,
%   regime 'under' (intrinsic loss dominates) or 'over' (coupling dominates).
%   A single power spectrum cannot tell the two regimes apart: use a gap series.
m = sqrt(max(s.Tmin,0)); if strcmpi(regime,'under'), m = -m; end
r.Qi = 2*s.Q/(1-m); r.Qc = 2*s.Q/(1+m);                % 1/Q = 1/Qi + 1/Qc
r.loss_dB_cm = 10*log10(exp(1))*2*pi*ng/(r.Qi*s.x0*1e-4);
end
