%latency to grating response program

[datafile,path] = uigetfile('C:\Users\Farran Briggs\Documents\MATLAB\workspaces\');
    load(datafile);
    
    name = 'Enter data structure entry for a NO LED tuning file';
    prompt = {'no LED structure entry'};
    numlines = 1;
    defaultparams = {'3'};
    params = inputdlg(prompt,name,numlines,defaultparams);
    r = str2double(params{1});
    
    for s = 1:length(data(r).oriHist(:,1)) %will need to update this to "SFHist" or "TFHist" etc and lines below
        figure
        bar(data(r).oriHist(s,1:250))
        if sum(data(r).oriHist(s,:)) > 0
            M = []; I = []; halfmax = []; HMt = [];
            [M,I] = max(data(r).oriHist(s,1:250));
            [halfmax,HMt] = find(data(r).oriHist(s,1:I) > M/2);
            peaktm(s) = I(1);
            latNLED(s) = HMt(1);
        end
    end
    
    name = 'Enter data structure entry for a WITH LED tuning file';
    prompt = {'with LED structure entry'};
    numlines = 1;
    defaultparams = {'4'};
    params = inputdlg(prompt,name,numlines,defaultparams);
    r = str2double(params{1});
    
    
    for s = 1:length(data(r).oriHist(:,1))
        figure
        bar(data(r).oriHist(s,1:250))
        if sum(data(r).oriHist(s,:)) > 0
            M = []; I = [];  halfmax = []; HMt = [];
            [M,I] = max(data(r).oriHist(s,1:250));
            [halfmax,HMt] = find(data(r).oriHist(s,1:I) > M/2);
            peaktmLED(s) = I(1);
            latLED(s) = HMt(1);
        end
    end
    
    resplats = latNLED';
    resplats(:,2) = latLED';

% subplot(4,1,1), bar(data(r).oriHist(s,1:250))
% hold on
% subplot(4,1,3), bar(data(r+1).oriHist(s,1:250))
% hold on
% subplot(4,1,2), plot(smooth(data(r).oriHist(s,1:250),11))
% hold on
% subplot(4,1,4), plot(smooth(data(r+1).oriHist(s,1:250),11))
