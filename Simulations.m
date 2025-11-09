clear all
format compact

Sf  = 200;
dur = 100;
tw  = 0.2;
stw = round(0.2*Sf);

rand('seed',102)
randn('seed',3)

% get time vector for stimulus ensembles
tse = (-stw+1:0)/Sf;

% get spike train
[spikes t] = makeSpikes(1/Sf, 4, dur);
stimes = t(spikes==1);
stimes(stimes<tw) = [];

% generate noisy data and add gaussian function preceding spikes 
sigma = 4;
y = exp(-0.5 * (((1:stw)-stw/1.5)./sigma).^2) * 20;
S = randn([1 length(t)])*10+30;
S(S<0) = 0;
for ii = 1 : length(stimes)
	ix = find(t==stimes(ii));
	S(ix-stw+1:ix) = S(ix-stw+1:ix) + y;
end

% spike-triggered ensembles
STE = deal([]);
for ii = 1 : length(stimes)
	[~,ix] = min(abs(t-stimes(ii)));
	STE(:,ii) = S(ix-stw+1:ix);
end

% all stimulus ensembles
SE = deal([]);
for ii = 1 : length(S)-stw
	SE(:,ii) = S(ii:ii+stw-1);
end

% estimate filter based on STA
[k nlin xb STA pSTE pSE] = LNPm_sta_estimate(STE,SE,21);

% new stimulus and stimulus ensembles
randn('seed',648)
sigma = 4;
y = exp(-0.5 * (((1:stw)-stw/1.5)./sigma).^2) * 30;
Sn = randn([1 length(t)])*10+30;
Sn(Sn<0) = 0;
stimes = rand([1 400])*(t(end)-tw)+tw;
for ii = 1 : length(stimes)
	[~,ix] = min(abs(t-stimes(ii)));
	Sn(ix-stw+1:ix) = Sn(ix-stw+1:ix) + y;
end
SEn = deal([]);
for ii = 1 : length(Sn)-stw
	SEn(:,ii) = Sn(ii:ii+stw-1);
end

% calculate instantanuos firing rate and spike train
iFR = LNPm_sta_predict(SEn,k,[],[],nlin,xb);
sp  = makeSpikes_nonHomog(1/Sf, iFR);
tFR = t(end-length(iFR)+1:end);



% --------------------------------
% Plotting
% --------------------------------

% plot stimulus and spikes
figure, set(gcf,'Color',[1 1 1])
subplot(2,1,1)
set(gca,'FontSize',12)
plot(t,S,'-k')
xlim([0 10])
xlabel('Time (s)')
ylabel('Sound level (dB)')
subplot(2,1,2), hold on
for ii = 1 : length(stimes)
	plot([stimes(ii) stimes(ii)],[0 1],'-k','LineWidth',2)
end
xlim([0 10])
ylim([-1 2])
axis off


% plot single spike-triggered stimulus ensembles
figure, set(gcf,'Color',[1 1 1])
set(gca,'FontSize',12)
imagesc(tse,1:size(STE,2),STE'),
set(gca,'YDir','normal')
set(gca,'CLim',[0 100])
xlabel('Time (s)')
ylabel('Spike-triggered stimulus ensemble')
colormap(flipud(pink(201)))
colorbar


% plot STA
ccol = [1 0 1; 0 1 0];
ixplot = [14 21; 26 29];
figure, set(gcf,'Color',[1 1 1])
subplot(2,2,[1 2]),hold on
set(gca,'FontSize',12)
plot(tse,mean(STE,2),'-k','LineWidth',2)
for ii = 1 : size(ixplot,1)
	plot(tse(ixplot(ii,1)),mean(STE(ixplot(ii,1),:),2),'o','Color',ccol(ii,:),'LineWidth',2)
	plot(tse(ixplot(ii,2)),mean(STE(ixplot(ii,2),:),2),'o','Color',ccol(ii,:),'LineWidth',2)
end
xlabel('Time (s)')
ylabel('Sound level (dB)')
title('Linear filter (STA)')
nn = 3;
ixs = 1:length(S)-stw;
for ii = 1 : size(ixplot,1)
	subplot(2,2,nn),hold on
	set(gca,'FontSize',12)
	plot(S(ixs),S(ixs+diff(ixplot(ii,:))),'.k','MarkerSize',20)
	plot(STE(ixplot(ii,1),:),STE(ixplot(ii,2),:),'.','Color',ccol(ii,:),'MarkerSize',18)
	xlabel(['Sound level (dB): t = ' num2str(tse(ixplot(ii,1)))])
	ylabel(['Sound level (dB): t = ' num2str(tse(ixplot(ii,2)))])
	xlim([0 120])
	ylim([0 120])
	daspect([1 1 1])
	nn = nn + 1;
end



% plot probability functions and non-parametric non-linearity
figure, set(gcf,'Color',[1 1 1]), hold on
subplot(1,2,1), hold on
set(gca,'FontSize',12)
plot(xb,pSE,'-k','LineWidth',2)
plot(xb,pSTE,'-r','LineWidth',2)
xlabel('Dot product')
ylabel('Proportion of dot products')
title('Output probability')
legend({'p(SE)' 'p(STE)'},'Location','NorthWest')
legend('boxoff')

subplot(1,2,2), hold on
set(gca,'FontSize',12)
plot(xb,nlin,'-k','LineWidth',2)
xlabel('Dot product')
ylabel('Firing rate')
title('Non-linear function')



% plot instantaneous firing rate
figure, set(gcf,'Color',[1 1 1])
subplot(3,1,1), hold on
set(gca,'FontSize',12)
plot(t,Sn,'-k')
xlim([0 10])
ylim([0 100])
ylabel('Sound level (dB)')
subplot(3,1,2), hold on
set(gca,'FontSize',12)
plot(tFR,iFR,'-k')
xlabel('Time (s)')
ylabel('Firing rate (Hz)')
xlim([0 10])
subplot(3,1,3), hold on
set(gca,'FontSize',12)
tsp = tFR(sp==1);
for ii = 1 : length(tsp)
	plot([tsp(ii) tsp(ii)],[0 1],'-k')
end
xlim([0 10])
ylim([-1 2])
axis off

