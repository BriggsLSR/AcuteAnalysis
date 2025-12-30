

%this opens up the data structure for each session (made with
%CreateDataStructure) and plots tuning data.

name = 'Enter Number of sessions to analyze';
prompt = {'Number of Sessions'};
numlines = 1;
defaultparams = {'1'};
params = inputdlg(prompt,name,numlines,defaultparams);
numRep = str2double(params{1});

for i = 1:numRep
    [datafile,path] = uigetfile('C:\Users\Farran Briggs\Documents\MATLAB\workspaces\');
    load(datafile);
    
    for r = 1:length(data)
        tunLEDtype(r,1) = str2num(char(data(r).results1(1,2)));
        tunLEDtype(r,2) = data(r).YesLED;
        if tunLEDtype(r,1)== 3 && length(data(r).results1(:,1))==10; %add cone info for SFcones
            tunLEDtype(r,3)=char(data(r).results1(10,2));
        else 
            tunLEDtype(r,3)=0;
        end
        numsteps(r) = str2num(char(data(1).results1(2,2)));
        if sum(sum(data(r).unitCts)) > 0
            numunits(r) = 3;
        elseif sum(sum(data(r).unitBts)) > 0
            numunits(r) = 2;
        else numunits(r) = 1;
        end
    end
    
    mult = round(mean(numunits));
    if mean(numsteps) == 10 & mult == 2
        tempzeros = zeros(10,length(channels)*2);
    elseif   mean(numsteps) == 10 & mult == 1
        tempzeros = zeros(10,length(channels)*1);
    else tempzeros = zeros(max(numsteps),length(channels)*3);
    end
    
    oriLED = find(tunLEDtype(:,1) == 1 & tunLEDtype(:,2) == 1);
    oriNoLED = find(tunLEDtype(:,1) == 1 & tunLEDtype(:,2) == 0);
    conLED = find(tunLEDtype(:,1) == 2 & tunLEDtype(:,2) == 1);
    conNoLED = find(tunLEDtype(:,1) == 2 & tunLEDtype(:,2) == 0);
    SFLED = find(tunLEDtype(:,1) == 3 & tunLEDtype(:,2) == 1 & tunLEDtype(:,3)==0);
    SFNoLED = find(tunLEDtype(:,1) == 3 & tunLEDtype(:,2) == 0 & tunLEDtype(:,3)==0);
    TFLED = find(tunLEDtype(:,1) == 4 & tunLEDtype(:,2) > 0);
    TFNoLED = find(tunLEDtype(:,1) == 4 & tunLEDtype(:,2) == 0);
    sizeLED = find(tunLEDtype(:,1) == 5 & tunLEDtype(:,2) == 1);
    sizeNoLED = find(tunLEDtype(:,1) == 5 & tunLEDtype(:,2) == 0);
    SFLNoLED = find(tunLEDtype(:,1) == 3 & tunLEDtype(:,2) == 0 & tunLEDtype(:,3)=='L');
    SFLLED = find(tunLEDtype(:,1) == 3 & tunLEDtype(:,2) == 1 & tunLEDtype(:,3)=='L');
    SFMNoLED = find(tunLEDtype(:,1) == 3 & tunLEDtype(:,2) == 0 & tunLEDtype(:,3)=='M');
    SFMLED = find(tunLEDtype(:,1) == 3 & tunLEDtype(:,2) == 1 & tunLEDtype(:,3)=='M');
    SFSNoLED = find(tunLEDtype(:,1) == 3 & tunLEDtype(:,2) == 0 & tunLEDtype(:,3)=='S');
    SFSLED = find(tunLEDtype(:,1) == 3 & tunLEDtype(:,2) == 1 & tunLEDtype(:,3)=='S');
    
    if length(oriLED) == 1
        OriYLED.f1 = data(oriLED).f1Ori;
        OriYLED.spont = data(oriLED).spontOri;
        OriYLED.sum = data(oriLED).sumOri;
        OYunits = data(oriLED(1)).units;
    elseif isempty(oriLED) == 1
        OriYLED.f1 = tempzeros; OriYLED.spont =  tempzeros; OriYLED.sum =  tempzeros;
        OYunits = (0:(360/max(numsteps)):(360-360/max(numsteps)));
    elseif length(oriLED) > 1
        OriYLED.f1 = (data(oriLED(1)).f1Ori + data(oriLED(2)).f1Ori) / 2;
        OriYLED.spont = (data(oriLED(1)).spontOri + data(oriLED(2)).spontOri) / 2;
        OriYLED.sum = (data(oriLED(1)).sumOri + data(oriLED(2)).sumOri) / 2;
        OYunits = data(oriLED(1)).units;
    end
    if length(oriNoLED) == 1
        OriNLED.f1 = data(oriNoLED).f1Ori;
        OriNLED.spont = data(oriNoLED).spontOri;
        OriNLED.sum = data(oriNoLED).sumOri;
        ONunits = data(oriNoLED(1)).units;
    elseif isempty(oriNoLED) == 1
        OriNLED.f1 =  tempzeros; OriNLED.spont = tempzeros; OriNLED.sum = tempzeros;
        ONunits = (0:(360/max(numsteps)):(360-360/max(numsteps)));
    elseif length(oriNoLED) > 1
        OriNLED.f1 = (data(oriNoLED(1)).f1Ori + data(oriNoLED(2)).f1Ori) / 2;
        OriNLED.spont = (data(oriNoLED(1)).spontOri + data(oriNoLED(2)).spontOri) / 2;
        OriNLED.sum = (data(oriNoLED(1)).sumOri + data(oriNoLED(2)).sumOri) / 2;
        ONunits = data(oriNoLED(1)).units;
    end
    
    if length(conLED) == 1
        ConYLED.f1 = data(conLED).f1Contrast;
        ConYLED.spont = data(conLED).spontContrast;
        ConYLED.sum = data(conLED).sumContrast;
        CYunits = data(conLED(1)).units;
    elseif isempty(conLED) == 1
        ConYLED.f1 = tempzeros; ConYLED.spont = tempzeros; ConYLED.sum = tempzeros;
        CYunits = logspace(0,2,max(numsteps));
    elseif length(conLED) > 1
        ConYLED.f1 = (data(conLED(1)).f1Contrast + data(conLED(2)).f1Contrast) / 2;
        ConYLED.spont = (data(conLED(1)).spontContrast + data(conLED(2)).spontContrast) / 2;
        ConYLED.sum = (data(conLED(1)).sumContrast + data(conLED(2)).sumContrast) / 2;
        CYunits = data(conLED(1)).units;
    end
    if length(conNoLED) == 1
        ConNLED.f1 = data(conNoLED).f1Contrast;
        ConNLED.spont = data(conNoLED).spontContrast;
        ConNLED.sum = data(conNoLED).sumContrast;
        CNunits = data(conNoLED(1)).units;
    elseif isempty(conNoLED) == 1
        ConNLED.f1 = tempzeros; ConNLED.spont = tempzeros; ConNLED.sum = tempzeros;
        CNunits = logspace(0,2,max(numsteps));
    elseif length(conNoLED) > 1
        ConNLED.f1 = (data(conNoLED(1)).f1Contrast + data(conNoLED(2)).f1Contrast) / 2;
        ConNLED.spont = (data(conNoLED(1)).spontContrast + data(conNoLED(2)).spontContrast) / 2;
        ConNLED.sum = (data(conNoLED(1)).sumContrast + data(conNoLED(2)).sumContrast) / 2;
        CNunits = data(conNoLED(1)).units;
    end
    
    if length(SFLED) == 1
        SFYLED.f1 = data(SFLED).f1SF;
        SFYLED.spont = data(SFLED).spontSF;
        SFYLED.sum = data(SFLED).sumSF;
        SFYunits = data(SFLED(1)).units;
    elseif isempty(SFLED) == 1
        SFYLED.f1 = tempzeros; SFYLED.spont = tempzeros; SFYLED.sum = tempzeros;
        SFYunits = linspace(0.01,1.5,max(numsteps));
    elseif length(SFLED) > 1
        SFYLED.f1 = cat(2,data(SFLED(1)).f1SF,data(SFLED(2)).f1SF);
        SFYLED.spont = cat(2,data(SFLED(1)).spontSF,data(SFLED(2)).spontSF);
        SFYLED.sum = cat(2,data(SFLED(1)).sumSF,data(SFLED(2)).sumSF);
        SFYunits = data(SFLED(1)).units;
    end
    if length(SFNoLED) == 1
        SFNLED.f1 = data(SFNoLED).f1SF;
        SFNLED.spont = data(SFNoLED).spontSF;
        SFNLED.sum = data(SFNoLED).sumSF;
        SFNunits = data(SFNoLED(1)).units;
    elseif isempty(SFNoLED) == 1
        SFNLED.f1 = tempzeros; SFNLED.spont = tempzeros; SFNLED.sum = tempzeros;
        SFNunits = linspace(0.01,1.5,max(numsteps));
    elseif length(SFNoLED) > 1
        SFNLED.f1 = (data(SFNoLED(1)).f1SF + data(SFNoLED(2)).f1SF) / 2;
        SFNLED.spont = (data(SFNoLED(1)).spontSF + data(SFNoLED(2)).spontSF) / 2;
        SFNLED.sum = (data(SFNoLED(1)).sumSF + data(SFNoLED(2)).sumSF) / 2;
        SFNunits = data(SFNoLED(1)).units;
    end
    
    if length(TFLED) == 1
        TFYLED.f1 = data(TFLED).f1TF;
        TFYLED.spont = data(TFLED).spontTF;
        TFYLED.sum = data(TFLED).sumTF;
        TFYunits = data(TFLED(1)).units;
    elseif isempty(TFLED) == 1
        TFYLED.f1 = tempzeros; TFYLED.spont = tempzeros; TFYLED.sum = tempzeros;
        TFYunits = logspace(0,1.5,max(numsteps));
    elseif length(TFLED) > 1
        TFYLED.f1 = (data(TFLED(1)).f1TF + data(TFLED(2)).f1TF) / 2;
        TFYLED.spont = (data(TFLED(1)).spontTF + data(TFLED(2)).spontTF) / 2;
        TFYLED.sum = (data(TFLED(1)).sumTF + data(TFLED(2)).sumTF) / 2;
        TFYunits = data(TFLED(1)).units;
    end
    if length(TFNoLED) == 1
        TFNLED.f1 = data(TFNoLED).f1TF;
        TFNLED.spont = data(TFNoLED).spontTF;
        TFNLED.sum = data(TFNoLED).sumTF;
        TFNunits = data(TFNoLED(1)).units;
    elseif isempty(TFNoLED) == 1
        TFNLED.f1 = tempzeros; TFNLED.spont = tempzeros; TFNLED.sum = tempzeros;
        TFNunits = logspace(0,1.5,max(numsteps));
    elseif length(TFNoLED) > 1
        TFNLED.f1 = (data(TFNoLED(1)).f1TF + data(TFNoLED(2)).f1TF) / 2;
        TFNLED.spont = (data(TFNoLED(1)).spontTF + data(TFNoLED(2)).spontTF) / 2;
        TFNLED.sum = (data(TFNoLED(1)).sumTF + data(TFNoLED(2)).sumTF) / 2;
        TFNunits = data(TFNoLED(1)).units;
    end
    
    if length(sizeLED) == 1
        sizeYLED.f1 = data(sizeLED).f1Size;
        sizeYLED.spont = data(sizeLED).spontSize;
        sizeYLED.sum = data(sizeLED).sumSize;
        SYunits = data(sizeLED(1)).units;
    elseif isempty(sizeLED) == 1
        sizeYLED.f1 = tempzeros; sizeYLED.spont = tempzeros; sizeYLED.sum = tempzeros;
        SYunits = logspace(-0.5,1.1,max(numsteps));
    elseif length(sizeLED) > 1
        sizeYLED.f1 = (data(sizeLED(1)).f1Size + data(sizeLED(2)).f1Size) / 2;
        sizeYLED.spont = (data(sizeLED(1)).spontSize + data(sizeLED(2)).spontSize) / 2;
        sizeYLED.sum = (data(sizeLED(1)).sumSize + data(sizeLED(2)).sumSize) / 2;
        SYunits = data(sizeLED(1)).units;
    end
    if length(sizeNoLED) == 1
        sizeNLED.f1 = data(sizeNoLED).f1Size;
        sizeNLED.spont = data(sizeNoLED).spontSize;
        sizeNLED.sum = data(sizeNoLED).sumSize;
        SNunits = data(sizeNoLED(1)).units;
    elseif isempty(sizeNoLED) == 1
        sizeNLED.f1 = tempzeros; sizeNLED.spont = tempzeros; sizeNLED.sum = tempzeros;
        SNunits = logspace(-0.5,1.1,max(numsteps));
    elseif length(sizeNoLED) > 1
        sizeNLED.f1 = (data(sizeNoLED(1)).f1Size + data(sizeNoLED(2)).f1Size) / 2;
        sizeNLED.spont = (data(sizeNoLED(1)).spontSize + data(sizeNoLED(2)).spontSize) / 2;
        sizeNLED.sum = (data(sizeNoLED(1)).sumSize + data(sizeNoLED(2)).sumSize) / 2;
        SNunits = data(sizeNoLED(1)).units;
    end
     if length(SFLLED) == 1
        SFLYLED.f1 = data(SFLLED).f1SF;
        SFLYLED.spont = data(SFLLED).spontSF;
        SFLYLED.sum = data(SFLLED).sumSF;
        SFLYunits = data(SFLLED(1)).units;
    elseif isempty(SFLLED) == 1
        SFLYLED.f1 = tempzeros; SFLYLED.spont = tempzeros; SFLYLED.sum = tempzeros;
        SFLYunits = linspace(0.01,1.5,max(numsteps));
    elseif length(SFLLED) > 1
        SFLYLED.f1 = cat(2,data(SFLLED(1)).f1SF,data(SFLLED(2)).f1SF);
        SFLYLED.spont = cat(2,data(SFLLED(1)).spontSF,data(SFLLED(2)).spontSF);
        SFLYLED.sum = cat(2,data(SFLLED(1)).sumSF,data(SFLLED(2)).sumSF);
        SFLYunits = data(SFLLED(1)).units;
    end
    if length(SFLNoLED) == 1
        SFLNLED.f1 = data(SFLNoLED).f1SF;
        SFLNLED.spont = data(SFLNoLED).spontSF;
        SFLNLED.sum = data(SFLNoLED).sumSF;
        SFNunits = data(SFLNoLED(1)).units;
    elseif isempty(SFLNoLED) == 1
        SFLNLED.f1 = tempzeros; SFLNLED.spont = tempzeros; SFLNLED.sum = tempzeros;
        SFLNunits = linspace(0.01,1.5,max(numsteps));
    elseif length(SFLNoLED) > 1
        SFLNLED.f1 = (data(SFLNoLED(1)).f1SF + data(SFLNoLED(2)).f1SF) / 2;
        SFLNLED.spont = (data(SFLNoLED(1)).spontSF + data(SFLNoLED(2)).spontSF) / 2;
        SFLNLED.sum = (data(SFLNoLED(1)).sumSF + data(SFLNoLED(2)).sumSF) / 2;
        SFLNunits = data(SFLNoLED(1)).units;
    end
    if length(SFMLED) == 1
        SFMYLED.f1 = data(SFMLED).f1SF;
        SFMYLED.spont = data(SFMLED).spontSF;
        SFMYLED.sum = data(SFMLED).sumSF;
        SFLYunits = data(SFMLED(1)).units;
    elseif isempty(SFMLED) == 1
        SFMYLED.f1 = tempzeros; SFMYLED.spont = tempzeros; SFMYLED.sum = tempzeros;
        SFMYunits = linspace(0.01,1.5,max(numsteps));
    elseif length(SFMLED) > 1
        SFMYLED.f1 = cat(2,data(SFMLED(1)).f1SF,data(SFMLED(2)).f1SF);
        SFMYLED.spont = cat(2,data(SFMLED(1)).spontSF,data(SFMLED(2)).spontSF);
        SFMYLED.sum = cat(2,data(SFMLED(1)).sumSF,data(SFMLED(2)).sumSF);
        SFMYunits = data(SFMLED(1)).units;
    end
    if length(SFMNoLED) == 1
        SFMNLED.f1 = data(SFMNoLED).f1SF;
        SFMNLED.spont = data(SFMNoLED).spontSF;
        SFMNLED.sum = data(SFMNoLED).sumSF;
        SFMunits = data(SFMNoLED(1)).units;
    elseif isempty(SFMNoLED) == 1
        SFMNLED.f1 = tempzeros; SFMNLED.spont = tempzeros; SFMNLED.sum = tempzeros;
        SFMNunits = linspace(0.01,1.5,max(numsteps));
    elseif length(SFMNoLED) > 1
        SFMNLED.f1 = (data(SFMNoLED(1)).f1SF + data(SFMNoLED(2)).f1SF) / 2;
        SFMNLED.spont = (data(SFMNoLED(1)).spontSF + data(SFMNoLED(2)).spontSF) / 2;
        SFMNLED.sum = (data(SFMNoLED(1)).sumSF + data(SFMNoLED(2)).sumSF) / 2;
        SFMNunits = data(SFMNoLED(1)).units;
    end
     if length(SFSLED) == 1
        SFSYLED.f1 = data(SFSLED).f1SF;
        SFSYLED.spont = data(SFSLED).spontSF;
        SFSYLED.sum = data(SFSLED).sumSF;
        SFSYunits = data(SFSLED(1)).units;
    elseif isempty(SFSLED) == 1
        SFSYLED.f1 = tempzeros; SFSYLED.spont = tempzeros; SFSYLED.sum = tempzeros;
        SFSYunits = linspace(0.01,1.5,max(numsteps));
    elseif length(SFSLED) > 1
        SFSYLED.f1 = cat(2,data(SFSLED(1)).f1SF,data(SFSLED(2)).f1SF);
        SFSYLED.spont = cat(2,data(SFSLED(1)).spontSF,data(SFSLED(2)).spontSF);
        SFSYLED.sum = cat(2,data(SFSLED(1)).sumSF,data(SFSLED(2)).sumSF);
        SFSYunits = data(SFSLED(1)).units;
    end
    if length(SFSNoLED) == 1
        SFSNLED.f1 = data(SFSNoLED).f1SF;
        SFSNLED.spont = data(SFSNoLED).spontSF;
        SFSNLED.sum = data(SFSNoLED).sumSF;
        SFSNunits = data(SFSNoLED(1)).units;
    elseif isempty(SFLNoLED) == 1
        SFSNLED.f1 = tempzeros; SFSNLED.spont = tempzeros; SFSNLED.sum = tempzeros;
        SFSNunits = linspace(0.01,1.5,max(numsteps));
    elseif length(SFSNoLED) > 1
        SFSNLED.f1 = (data(SFSNoLED(1)).f1SF + data(SFSNoLED(2)).f1SF) / 2;
        SFSNLED.spont = (data(SFSNoLED(1)).spontSF + data(SFSNoLED(2)).spontSF) / 2;
        SFSNLED.sum = (data(SFSNoLED(1)).sumSF + data(SFSNoLED(2)).sumSF) / 2;
        SFSNunits = data(SFSNoLED(1)).units;
    end
    ls = [length(OriYLED.sum(1,:)) length(ConYLED.sum(1,:)) length(SFYLED.sum(1,:)) length(TFYLED.sum(1,:)) length(sizeYLED.sum(1,:))];
    if max(ls) == min(ls)
        %do nothing
    else minls = find(ls < max(ls));
    for f = 1:length(minls)
        switch minls(f)
            case 1
                OriYLED.sum(:,min(ls)+1:max(ls)) = zeros;
                OriNLED.sum(:,min(ls)+1:max(ls)) = zeros;
                OriYLED.spont(:,min(ls)+1:max(ls)) = zeros;
                OriNLED.spont(:,min(ls)+1:max(ls)) = zeros;
                OriYLED.f1(:,min(ls)+1:max(ls)) = zeros;
                OriNLED.f1(:,min(ls)+1:max(ls)) = zeros;
            case 2
                ConYLED.sum(:,min(ls)+1:max(ls)) = zeros;
                ConNLED.sum(:,min(ls)+1:max(ls)) = zeros;
                ConYLED.spont(:,min(ls)+1:max(ls)) = zeros;
                ConNLED.spont(:,min(ls)+1:max(ls)) = zeros;
                ConYLED.f1(:,min(ls)+1:max(ls)) = zeros;
                ConNLED.f1(:,min(ls)+1:max(ls)) = zeros;
            case 3
                SFYLED.sum(:,min(ls)+1:max(ls)) = zeros;
                SFNLED.sum(:,min(ls)+1:max(ls)) = zeros;
                SFYLED.spont(:,min(ls)+1:max(ls)) = zeros;
                SFNLED.spont(:,min(ls)+1:max(ls)) = zeros;
                SFYLED.f1(:,min(ls)+1:max(ls)) = zeros;
                SFNLED.f1(:,min(ls)+1:max(ls)) = zeros;
            case 4
                TFYLED.sum(:,min(ls)+1:max(ls)) = zeros;
                TFNLED.sum(:,min(ls)+1:max(ls)) = zeros;
                TFYLED.spont(:,min(ls)+1:max(ls)) = zeros;
                TFNLED.spont(:,min(ls)+1:max(ls)) = zeros;
                TFYLED.f1(:,min(ls)+1:max(ls)) = zeros;
                TFNLED.f1(:,min(ls)+1:max(ls)) = zeros;
            case 5
                sizeYLED.sum(:,min(ls)+1:max(ls)) = zeros;
                sizeNLED.sum(:,min(ls)+1:max(ls)) = zeros;
                sizeYLED.spont(:,min(ls)+1:max(ls)) = zeros;
                sizeNLED.spont(:,min(ls)+1:max(ls)) = zeros;
                sizeYLED.f1(:,min(ls)+1:max(ls)) = zeros;
                sizeNLED.f1(:,min(ls)+1:max(ls)) = zeros;
        end
    end
    end
    
    %plot unit As first
    for j = 1:(length(channels)*1)
        if sum(ConNLED.sum(:,j)) > 0
        figure(j)
        subplot(2,3,1), plot(OYunits,OriYLED.sum(:,j),'b') 
        hold on
        subplot(2,3,1),plot(ONunits,OriNLED.sum(:,j),'k')
        hold on
        subplot(2,3,1),plot(OYunits,OriYLED.spont(:,j),'b.')
        hold on
        subplot(2,3,1),plot(ONunits,OriNLED.spont(:,j),'k.')
        hold on
        title Ori
        %         subplot(2,2,1), plot(OYunits,OriYLED.f1(:,j),'b--')
        %         hold on
        %         subplot(2,2,1),plot(ONunits,OriNLED.f1(:,j),'k--')
        %         hold on
        
        subplot(2,3,2), plot(CYunits,ConYLED.sum(:,j),'b')
        hold on
        subplot(2,3,2),plot(CNunits,ConNLED.sum(:,j),'k')
        hold on
        subplot(2,3,2),plot(CYunits,ConYLED.spont(:,j),'b.')
        hold on
        subplot(2,3,2),plot(CNunits,ConNLED.spont(:,j),'k.')
        hold on
        title Con
        %         subplot(2,2,2), plot(CYunits,ConYLED.f1(:,j),'b--')
        %         hold on
        %         subplot(2,2,2),plot(CNunits,ConNLED.f1(:,j),'k--')
        %         hold on
        
        subplot(2,3,3), plot(SFYunits,SFYLED.sum(:,j),'b')
        hold on
        subplot(2,3,3),plot(SFNunits,SFNLED.sum(:,j),'k')
        hold on
        subplot(2,3,3),plot(SFYunits,SFYLED.spont(:,j),'b.')
        hold on
        subplot(2,3,3),plot(SFNunits,SFNLED.spont(:,j),'k.')
        hold on
        title SF
        %         subplot(2,2,3), plot(SFYunits,SFYLED.f1(:,j),'b--')
        %         hold on
        %         subplot(2,2,3),plot(SFNunits,SFNLED.f1(:,j),'k--')
        %         hold on
        
        subplot(2,3,4), plot(TFYunits,TFYLED.sum(:,j),'b')
        hold on
        subplot(2,3,4),plot(TFNunits,TFNLED.sum(:,j),'k')
        hold on
        subplot(2,3,4),plot(TFYunits,TFYLED.spont(:,j),'b.')
        hold on
        subplot(2,3,4),plot(TFNunits,TFNLED.spont(:,j),'k.')
        hold on
        title TF
        %         subplot(2,2,4), plot(TFYunits,TFYLED.f1(:,j),'b--')
        %         hold on
        %         subplot(2,2,4),plot(TFNunits,TFNLED.f1(:,j),'k--')
        
        subplot(2,3,5), plot(SYunits,sizeYLED.sum(:,j),'b')
        hold on
        subplot(2,3,5),plot(SNunits,sizeNLED.sum(:,j),'k')
        hold on
        subplot(2,3,5),plot(SYunits,sizeYLED.spont(:,j),'b.')
        hold on
        subplot(2,3,5),plot(SNunits,sizeNLED.spont(:,j),'k.')
        hold on
        title Size1
        %         subplot(2,2,4), plot(TFYunits,TFYLED.f1(:,j),'b--')
        %         hold on
        %         subplot(2,2,4),plot(TFNunits,TFNLED.f1(:,j),'k--')
        
        subplot(2,3,6), plot(SFYunits,SFLYLED.sum(:,j),'r')
        hold on
        subplot(2,3,6), plot(SFNunits,SFLNLED.sum(:,j),'--r')
        hold on
        subplot(2,3,6), plot(SFNunits,SFLNLED.spont(:,j),'.r')
        hold on
        subplot(2,3,6), plot(SFYunits,SFMYLED.sum(:,j),'g')
        hold on
        subplot(2,3,6), plot(SFNunits,SFMNLED.sum(:,j),'--g')
        hold on
        subplot(2,3,6), plot(SFNunits,SFMNLED.spont(:,j),'.g')
        hold on
        subplot(2,3,6), plot(SFYunits,SFSYLED.sum(:,j),'c')
        hold on
        subplot(2,3,6), plot(SFNunits,SFSNLED.sum(:,j),'--c')
        hold on
        subplot(2,3,6), plot(SFNunits,SFSNLED.spont(:,j),'.c')
        hold on
        title coneSF
        end
    end
    
    %plot unit Bs if present
    for j = (length(channels)+1):(length(channels)*(mult))
        if sum(ConNLED.sum(:,j)) > 0
        figure(j)
        if length(OriYLED.sum(1,:)) > length(channels) && length(OriNLED.sum(1,:)) > length(channels)
        subplot(2,3,1), plot(OYunits,OriYLED.sum(:,j),'b')
        hold on 
        subplot(2,3,1),plot(ONunits,OriNLED.sum(:,j),'k')
        hold on
        subplot(2,3,1),plot(OYunits,OriYLED.spont(:,j),'b.')
        hold on
        subplot(2,3,1),plot(ONunits,OriNLED.spont(:,j),'k.')
        hold on
        title Ori
        %         subplot(2,2,1), plot(OYunits,OriYLED.f1(:,j),'b--')
        %         hold on
        %         subplot(2,2,1),plot(ONunits,OriNLED.f1(:,j),'k--')
        %         hold on
        end
        if length(ConYLED.sum(1,:)) > length(channels) && length(ConNLED.sum(1,:)) > length(channels)
        subplot(2,3,2), plot(CYunits,ConYLED.sum(:,j),'b')
        hold on
        subplot(2,3,2),plot(CNunits,ConNLED.sum(:,j),'k')
        hold on
        subplot(2,3,2),plot(CYunits,ConYLED.spont(:,j),'b.')
        hold on
        subplot(2,3,2),plot(CNunits,ConNLED.spont(:,j),'k.')
        hold on
        title Con
        %         subplot(2,2,2), plot(CYunits,ConYLED.f1(:,j),'b--')
        %         hold on
        %         subplot(2,2,2),plot(CNunits,ConNLED.f1(:,j),'k--')
        %         hold on
        end
        if length(SFYLED.sum(1,:)) > length(channels) && length(SFNLED.sum(1,:)) > length(channels)
        subplot(2,3,3), plot(SFYunits,SFYLED.sum(:,j),'b')
        hold on
        subplot(2,3,3),plot(SFNunits,SFNLED.sum(:,j),'k')
        hold on
        subplot(2,3,3),plot(SFYunits,SFYLED.spont(:,j),'b.')
        hold on
        subplot(2,3,3),plot(SFNunits,SFNLED.spont(:,j),'k.')
        hold on
        title SF
        %         subplot(2,2,3), plot(SFYunits,SFYLED.f1(:,j),'b--')
        %         hold on
        %         subplot(2,2,3),plot(SFNunits,SFNLED.f1(:,j),'k--')
        %         hold on
        end
        if length(TFYLED.sum(1,:)) > length(channels) && length(TFNLED.sum(1,:)) > length(channels)
        subplot(2,3,4), plot(TFYunits,TFYLED.sum(:,j),'b')
        hold on
        subplot(2,3,4),plot(TFNunits,TFNLED.sum(:,j),'k')
        hold on
        subplot(2,3,4),plot(TFYunits,TFYLED.spont(:,j),'b.')
        hold on
        subplot(2,3,4),plot(TFNunits,TFNLED.spont(:,j),'k.')
        hold on
        title TF
        %         subplot(2,2,4), plot(TFYunits,TFYLED.f1(:,j),'b--')
        %         hold on
        %         subplot(2,2,4),plot(TFNunits,TFNLED.f1(:,j),'k--')
        end
        if length(sizeYLED.sum(1,:)) > length(channels) && length(sizeNLED.sum(1,:)) > length(channels)
        subplot(2,3,5), plot(SYunits,sizeYLED.sum(:,j),'b')
        hold on
        subplot(2,3,5),plot(SNunits,sizeNLED.sum(:,j),'k')
        hold on
        subplot(2,3,5),plot(SYunits,sizeYLED.spont(:,j),'b.')
        hold on
        subplot(2,3,5),plot(SNunits,sizeNLED.spont(:,j),'k.')
        hold on
        title Size1
        %         subplot(2,2,4), plot(TFYunits,TFYLED.f1(:,j),'b--')
        %         hold on
        %         subplot(2,2,4),plot(TFNunits,TFNLED.f1(:,j),'k--')
        subplot(2,3,6), plot(SFYunits,SFLYLED.sum(:,j),'r')
        hold on
        subplot(2,3,6), plot(SFNunits,SFLNLED.sum(:,j),'--r')
        hold on
        subplot(2,3,6), plot(SFNunits,SFLNLED.spont(:,j),'.r')
        hold on
        subplot(2,3,6), plot(SFYunits,SFMYLED.sum(:,j),'g')
        hold on
        subplot(2,3,6), plot(SFNunits,SFMNLED.sum(:,j),'--g')
        hold on
        subplot(2,3,6), plot(SFNunits,SFMNLED.spont(:,j),'.g')
        hold on
        subplot(2,3,6), plot(SFYunits,SFSYLED.sum(:,j),'c')
        hold on
        subplot(2,3,6), plot(SFNunits,SFSNLED.sum(:,j),'--c')
        hold on
        subplot(2,3,6), plot(SFNunits,SFSNLED.spont(:,j),'.c')
        hold on
        title coneSF
        end
        end
    end
     %plot unit Cs if present
    for j = ((length(channels)*2)+1):(length(channels)*mult)
        if sum(ConNLED.sum(:,j)) > 0
        figure(j)
        if length(OriYLED.sum(1,:)) > length(channels) && length(OriNLED.sum(1,:)) > length(channels)
        subplot(2,3,1), plot(OYunits,OriYLED.sum(:,j),'b')
        hold on 
        subplot(2,3,1),plot(ONunits,OriNLED.sum(:,j),'k')
        hold on
        subplot(2,3,1),plot(OYunits,OriYLED.spont(:,j),'b.')
        hold on
        subplot(2,3,1),plot(ONunits,OriNLED.spont(:,j),'k.')
        hold on
        title Ori 
        %         subplot(2,2,1), plot(OYunits,OriYLED.f1(:,j),'b--')
        %         hold on
        %         subplot(2,2,1),plot(ONunits,OriNLED.f1(:,j),'k--')
        %         hold on
        end
        if length(ConYLED.sum(1,:)) > length(channels) && length(ConNLED.sum(1,:)) > length(channels)
        subplot(2,3,2), plot(CYunits,ConYLED.sum(:,j),'b')
        hold on
        subplot(2,3,2),plot(CNunits,ConNLED.sum(:,j),'k')
        hold on
        subplot(2,3,2),plot(CYunits,ConYLED.spont(:,j),'b.')
        hold on
        subplot(2,3,2),plot(CNunits,ConNLED.spont(:,j),'k.')
        hold on
        title Con
        %         subplot(2,2,2), plot(CYunits,ConYLED.f1(:,j),'b--')
        %         hold on
        %         subplot(2,2,2),plot(CNunits,ConNLED.f1(:,j),'k--')
        %         hold on
        end
        if length(SFYLED.sum(1,:)) > length(channels) && length(SFNLED.sum(1,:)) > length(channels)
        subplot(2,3,3), plot(SFYunits,SFYLED.sum(:,j),'b')
        hold on
        subplot(2,3,3),plot(SFNunits,SFNLED.sum(:,j),'k')
        hold on
        subplot(2,3,3),plot(SFYunits,SFYLED.spont(:,j),'b.')
        hold on
        subplot(2,3,3),plot(SFNunits,SFNLED.spont(:,j),'k.')
        hold on
        title SF
        %         subplot(2,2,3), plot(SFYunits,SFYLED.f1(:,j),'b--')
        %         hold on
        %         subplot(2,2,3),plot(SFNunits,SFNLED.f1(:,j),'k--')
        %         hold on
        end
        if length(TFYLED.sum(1,:)) > length(channels) && length(TFNLED.sum(1,:)) > length(channels)
        subplot(2,3,4), plot(TFYunits,TFYLED.sum(:,j),'b')
        hold on
        subplot(2,3,4),plot(TFNunits,TFNLED.sum(:,j),'k')
        hold on
        subplot(2,3,4),plot(TFYunits,TFYLED.spont(:,j),'b.')
        hold on
        subplot(2,3,4),plot(TFNunits,TFNLED.spont(:,j),'k.')
        hold on
        title TF
        %         subplot(2,2,4), plot(TFYunits,TFYLED.f1(:,j),'b--')
        %         hold on
        %         subplot(2,2,4),plot(TFNunits,TFNLED.f1(:,j),'k--')
        end
        if length(sizeYLED.sum(1,:)) > length(channels) && length(sizeNLED.sum(1,:)) > length(channels)
        subplot(2,3,5), plot(SYunits,sizeYLED.sum(:,j),'b')
        hold on
        subplot(2,3,5),plot(SNunits,sizeNLED.sum(:,j),'k')
        hold on
        subplot(2,3,5),plot(SYunits,sizeYLED.spont(:,j),'b.')
        hold on
        subplot(2,3,5),plot(SNunits,sizeNLED.spont(:,j),'k.')
        hold on
        title Size1
        %         subplot(2,2,4), plot(TFYunits,TFYLED.f1(:,j),'b--')
        %         hold on
        %         subplot(2,2,4),plot(TFNunits,TFNLED.f1(:,j),'k--')
        subplot(2,3,6), plot(SFYunits,SFLYLED.sum(:,j),'r')
        hold on
        subplot(2,3,6), plot(SFNunits,SFLNLED.sum(:,j),'--r')
        hold on
        subplot(2,3,6), plot(SFNunits,SFLNLED.spont(:,j),'.r')
        hold on
        subplot(2,3,6), plot(SFYunits,SFMYLED.sum(:,j),'g')
        hold on
        subplot(2,3,6), plot(SFNunits,SFMNLED.sum(:,j),'--g')
        hold on
        subplot(2,3,6), plot(SFNunits,SFMNLED.spont(:,j),'.g')
        hold on
        subplot(2,3,6), plot(SFYunits,SFSYLED.sum(:,j),'c')
        hold on
        subplot(2,3,6), plot(SFNunits,SFSNLED.sum(:,j),'--c')
        hold on
        subplot(2,3,6), plot(SFNunits,SFSNLED.spont(:,j),'.c')
        hold on
        title coneSF
        end
        end
    end
    save([path datafile],'data','filelist','channels','OriYLED','OriNLED','ConYLED','ConNLED','SFYLED','SFNLED','TFYLED','TFNLED','sizeNLED','sizeYLED','SFLNLED', 'SFLYLED', 'SFMNLED', 'SFMYLED', 'SFSNLED', 'SFSYLED', '-mat')
    clear channels data filelist units OriYLED OriNLED ConYLED ConNLED SFYLED SFNLED TFYLED TFNLED sizeNLED sizeYLED SFLNLED SFLYLED SFMNLED SFMYLED SFSNLED SFSYLED
    end