rng(1); x = linspace(1.549,1.551,1500); x0 = 1.55013; w = 1.55/2e4; v = 2*(x-x0)/w;
s = fit_resonance(x,0.8+20*(x-1.55)+(-0.6+0.15*v)./(1+v.^2)+0.005*randn(size(x)));
assert(abs(s.x0-x0) < w/100 && abs(s.fwhm/w-1) < 0.02 && abs(s.A+0.6) < 0.01 && abs(s.F-0.15) < 0.01,'Fano parameters');
% exact all-pass ring: intrinsic loss is recovered in both coupling regimes
ng = 2; L = 500; loss = 3; a = 10^(-loss*L*1e-4/20); m = 645; lr = ng*L/m;
x = lr*(1+linspace(-2e-4,2e-4,4001)); ph = 2*pi*ng*L./x; reg = {'over','under'};
rr = [a-0.01, a+0.01];
for j = 1:2
    r = rr(j); T = abs((r-a*exp(1i*ph))./(1-r*a*exp(1i*ph))).^2; q = ring_loss(fit_resonance(x,T),ng,reg{j});
    assert(abs(q.loss_dB_cm/loss-1) < 0.02,'%s-coupled loss %g',reg{j},q.loss_dB_cm);
end
assert(isequal(find_dips(1-exp(-((1:300)-80).^2/20)-0.5*exp(-((1:300)-200).^2/20),0.2,20),[80 200]),'dips');
disp('PASS resonance-q-fitting');
