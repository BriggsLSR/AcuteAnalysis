%calculating average first spike per event time (latency), and first spike jitter
%(spike timing precision), and transient/sustained index for TransSust and Flash data files

[datafile,path] = uigetfile('C:\Users\Farran Briggs\Documents\MATLAB\workspaces\');
load(datafile);

for r = 1:length(data)
    dur = str2double(data(r).results1(4,2));
    gratts=[]; psth = []; trialspx = []; timevec = []; rastmat=[]; jit=[]; spkwin=[]; spkdist=[];
    gratts = data(r).gratcyclets;
    for j = 1:length(data(r).unitAts(1,:))
        if data(r).unitAts(1,j) ~= 0
            [psth trialspx] = mpsth(data(r).unitAts(:,j),gratts,'pre',800,'post',1000,'chart',2);
            [rastmat timevec] = mraster(trialspx,800,1000);
            % --- add rep & channel label ---
            lbl = sprintf('Rep %d — ch %d', r, j);
            fig = gcf; set(fig, 'Name', lbl);
            try
                sgtitle(lbl);                  % R2018b+
            catch
                % Fallback: add a top annotation (works on older MATLAB)
                annotation(fig,'textbox',[0 0.95 1 0.05], 'String', lbl, ...
                           'EdgeColor','none','HorizontalAlignment','center','FontWeight','bold');
            end
        end
    end

    for j = 1:length(data(r).unitBts(1,:))
        if data(r).unitBts(1,j) ~= 0
            [psth trialspx] = mpsth(data(r).unitBts(:,j),gratts,'pre',800,'post',1000,'chart',2);
            [rastmat timevec] = mraster(trialspx,800,1000);
            lbl = sprintf('Rep %d — ch %d', r, j);
            fig = gcf; set(fig, 'Name', lbl);
            try
                sgtitle(lbl);
            catch
                annotation(fig,'textbox',[0 0.95 1 0.05], 'String', lbl, ...
                           'EdgeColor','none','HorizontalAlignment','center','FontWeight','bold');
            end
        end
    end

    for j = 1:length(data(r).unitCts(1,:))
        if data(r).unitCts(1,j) ~= 0
            [psth trialspx] = mpsth(data(r).unitCts(:,j),gratts,'pre',800,'post',1000,'chart',2);
            [rastmat timevec] = mraster(trialspx,800,1000);
            lbl = sprintf('Rep %d — ch %d', r, j);
            fig = gcf; set(fig, 'Name', lbl);
            try
                sgtitle(lbl);
            catch
                annotation(fig,'textbox',[0 0.95 1 0.05], 'String', lbl, ...
                           'EdgeColor','none','HorizontalAlignment','center','FontWeight','bold');
            end
        end
    end

    %if data(r(i)).YesLED == 1 %%% make sure to uncomment this if/end statement for running with LED
    % pause
    % name = 'Pick peak bin LED';
    % prompt = {'peak bin (msec)','window (msec)','sust.add'}; % x of the peak, window of jitter is +/-
    % defaultparams = {'[71]','2','50'};
    % params = inputdlg(prompt,name,numlines,defaultparams);
    % pkbin = str2num(params{1});
    % jitwin = str2num(params{2});
    % sustadd = str2num(params{3});
    %end

    % Output(i,1) = pkbin;
    % Output(i,2) = jitwin;
    % Output(i,3) = sustadd;
    % Output(i,4) = psth(pkbin,2) / length(gratts); %reliability = probability of spike in bin across trials
    %
    % jit = psth(pkbin-jitwin:pkbin+jitwin,2);
    % ft = fit((pkbin-jitwin:pkbin+jitwin)',jit,'gauss1');
    % Output(i,5) = ft.c1*2; %jitter as
    % STD of distribution of spikes around peak bin

    % [a,b] = max(psth(pkbin:pkbin+10,2));
    % pkbin2 = pkbin + b - 2;
    % spkwin = rastmat(:,pkbin2:pkbin2+spktmwin);
    % for y = 1:length(spkwin(:,1))
    %     for x = 1:length(combos(:,1))
    %     spkdist(y,x) = isequal(spkwin(y,:),combos(x,:));
    %     end
    % end
    % sumprob(i,:) = sum(spkdist,1);
end
% tempprob = sumprob;
% tempprob(:,singles) = [];
% tempprob2 = sumprob(:,singles);
% Output(:,6) = sum(tempprob(:,2:end),2)./800;
% Output(:,7) = sum(tempprob2,2)./800;

% pkbin = round(ft.b1);
% jitwin2 = round(ft.c1/2);
% 
% Onset = sum(psth(pkbin-jitwin2:pkbin+jitwin2,2))/(jitwin2*2);
% Sust = sum(psth(pkbin+jitwin2*2:pkbin+jitwin2*2+sustadd,2)) / sustadd;
% Output(:,8) = Onset/Sust;

%figure
% bar(tempprob(2,2:end),'k')
% hold on
%bar(tempprob(1,2:end),'b')
%figure
% bar(tempprob2(2,2:end),'k')
% hold on
%bar(tempprob2(1,2:end),'b')

% for b = 1:(length(rastmat(:,1)))
%             c = []; d=[]; f=[];
%             c = find(rastmat(b,:) == 1);
%             if isempty(c) == 1
%                 spktm(b) = NaN;
%                 spknumOnset(b) = 0;
%                 spknumSust(b) = 0;
%             else
%                 d = find(c > pkbin & c < pkbin + 20);
%                 if isempty(d)==1
%                     spktm(b) = NaN;
%                 else
%                     spktm(b) = c(d(1));
%                 end
%                 f = find(c >= (pkbin + 20) & c < dur);
%                 spknumOnset(b) = length(d);
%                 spknumSust(b) = length(f);
%             end
%         end
%         M = []; I = []; halfmax = []; HMt = []; lat=[];
%         PSTH = sum(rastmat(:,:),1);
%         [M I] = max(PSTH(pkbin:pkbin+20));
%         [halfmax HMt] = find(PSTH(pkbin:pkbin+I) > M/2);
%         switch OnOff
%             case 0
%                 lat = HMt(1) + pkbin-1;
%             case 1
%                 lat = HMt(1) + (pkbin-1) - 30;
%         end
%         Output(i,3) = lat;
%         Output(i,4) = nanmean(spknumOnset)/0.02;
%         Output(i,5) = nanstd(spknumOnset)^2/0.02;
%         Output(i,6) = nanstd(spktm);
