function s = fit_resonance(x,T)
%FIT_RESONANCE  Fit one Lorentzian or Fano line with a linear baseline.
%   x wavelength or frequency, T measured power transmission or reflection.
%   Model: T = b0 + b1*(x-mean) + (A + F*e)/(1+e^2), e = 2*(x-x0)/w.
%   s: x0, fwhm, Q = x0/fwhm, A (negative for a dip), F (asymmetry), baseline at
%   x0, extremum-to-baseline ratio Tmin (symmetric part), rms error, fitted curve.
x = x(:); T = T(:); xm = mean(x); X = max(x)-min(x);
b = [ones(size(x)) x-xm]\T; d = T-b(1)-b(2)*(x-xm); best = inf;
[~,ip] = max(abs(d));
for w0 = X*[0.01 0.03 0.1 0.3]                          % linear terms solved exactly
    q = fminsearch(@(q) model(q,x,T,xm,X),[(x(ip)-xm)/X, log(w0/X)],optimset('Display','off','TolX',1e-10,'TolFun',1e-16,'MaxFunEvals',4000,'MaxIter',4000));
    e = model(q,x,T,xm,X); if e < best, best = e; qb = q; end
end
[e,c,y] = model(qb,x,T,xm,X); s.x0 = xm+qb(1)*X; s.fwhm = X*exp(qb(2)); s.Q = s.x0/s.fwhm;
s.A = c(3); s.F = c(4); s.baseline = c(1)+c(2)*(s.x0-xm); s.Tmin = 1+s.A/s.baseline;
s.rms = sqrt(e/numel(x)); s.fit = y;
end
function [e,c,y] = model(q,x,T,xm,X)
v = 2*(x-xm-q(1)*X)/(X*exp(q(2))); L = 1./(1+v.^2); M = [ones(size(x)) x-xm L v.*L];
c = M\T; y = M*c; e = sum((y-T).^2);
end
