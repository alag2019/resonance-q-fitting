% Synthetic noisy spectrum of a 60 um ring: find dips, fit each, extract the loss.
clear; close all; rng(3); ng = 1.90; R = 60; Lr = 2*pi*R; loss = 4; r = 0.985;
a = 10^(-loss*Lr*1e-4/20); lam = linspace(0.734,0.742,16001);
ph = 2*pi*ng*Lr./lam; T = abs((r-a*exp(1i*ph))./(1-r*a*exp(1i*ph))).^2.*(1+4*(lam-0.738))+0.01*randn(size(lam));
i = find_dips(movmean(T,9),0.2,300); figure('Color','w','Position',[100 100 900 360]);
subplot(1,2,1); plot(lam,T); xlabel('wavelength (\mum)'); ylabel('T'); grid on; title('spectrum');
x0 = zeros(size(i)); Q = x0; al = x0;
for k = 1:numel(i)
    w = max(1,i(k)-250):min(numel(lam),i(k)+250); s = fit_resonance(lam(w),T(w)); q = ring_loss(s,ng,'under');
    if r < a, q = ring_loss(s,ng,'over'); end
    x0(k) = s.x0; Q(k) = s.Q; al(k) = q.loss_dB_cm;
    if k == 2, subplot(1,2,2); plot(lam(w),T(w),'.',lam(w),s.fit,'r','LineWidth',1.5); grid on; title(sprintf('Q = %.0f',s.Q)); xlabel('wavelength (\mum)'); end
end
saveas(gcf,'example.png');
fprintf('group index from dip spacing: %.4f (true %.2f)\n',mean(x0(1:end-1).*x0(2:end)./diff(x0))/Lr,ng);
fprintf('mean loaded Q %.0f, mean loss %.2f dB/cm (true %.1f)\n',mean(Q),mean(al),loss);
