%mseq and impulse response calculation for good units
PeakFrames = [];

[datafile,path] = uigetfile('C:\Users\Farran Briggs\Documents\MATLAB\workspaces\');
load(datafile);

name = 'Enter cell number to analyze';  %%This opens an input GUI
prompt = {'Cell #','AorB?','data structure fields'};
numlines = 1;
defaultparams = {'5','1','[1 2]'};
params = inputdlg(prompt,name,numlines,defaultparams);
unitnum = str2double(params{1});
AorB = str2double(params{2});
fields = str2num(params{3});

% numchannels = length(channels);
% b = find(GoodUnits(:,2) > numchannels);
% a = find(GoodUnits(:,2) <= numchannels);
% GoodUnitBs = GoodUnits(b,:);
% GoodUnitAs = GoodUnits(a,:);
if isempty(PeakFrames) == 0
    PeakFrameAs = PeakFrames(a,:);
    PeakFrameBs = PeakFrames(b,:);
end

for r = 1:length(fields)
    datanum = fields(r);
    FPT = str2double(data(datanum).results{4,2}) / 10;
    gridsize = str2double(data(datanum).results{3,2});
    if gridsize < 10 || gridsize > 20
        display('gridsize is either too small or too big');
    end
    degperpix = gridsize / 16;
    switch AorB
        case 1
            kA = data(datanum).kernelAs(:,:,unitnum);
            KernelS.MseqN1 = interp2(reshape(kA(:,1),16,16),2);
            KernelS.Mseq0 = interp2(reshape(kA(:,2),16,16),2);
            KernelS.Mseq1 = interp2(reshape(kA(:,3),16,16),2);
            KernelS.Mseq2 = interp2(reshape(kA(:,4),16,16),2);
            KernelS.Mseq3 = interp2(reshape(kA(:,5),16,16),2);
            KernelS.Mseq4 = interp2(reshape(kA(:,6),16,16),2);
          
        case 2
            kB = data(datanum).kernelBs(:,:,unitnum);
            KernelS.MseqN1 = interp2(reshape(kB(:,1),16,16),2);
            KernelS.Mseq0 = interp2(reshape(kB(:,2),16,16),2);
            KernelS.Mseq1 = interp2(reshape(kB(:,3),16,16),2);
            KernelS.Mseq2 = interp2(reshape(kB(:,4),16,16),2);
            KernelS.Mseq3 = interp2(reshape(kB(:,5),16,16),2);
            KernelS.Mseq4 = interp2(reshape(kB(:,6),16,16),2);
    end
    
    scrsz = get(groot,'ScreenSize');
    figure('OuterPosition',[1 scrsz(4)/3 scrsz(3)/1.25 scrsz(4)/3])
    subplot(1,5,4)
    imagesc(KernelS.Mseq0)
    hold on
    subplot(1,5,3)
    imagesc(KernelS.Mseq1)
    hold on
    subplot(1,5,2)
    imagesc(KernelS.Mseq2)
    hold on
    subplot(1,5,1)
    imagesc(KernelS.Mseq3)
    hold on
    
    if isempty(PeakFrames) == 1
        name = 'Enter frame for peak response and ON or OFF';
        prompt = {'Peak Resp Frame', 'ON(1) or OFF(0)'};
        numlines = 1;
        defaultparams = {'2','0'};
        params = inputdlg(prompt,name,numlines,defaultparams);
        peakFrame = str2double(params{1});
        OnOff = str2double(params{2});
    else peakFrame = PeakFrameAs(r,1);
        OnOff = PeakFrameAs(r,2);
    end
    
    switch peakFrame
        case 1
            if OnOff == 1
                [f,z] = max(max(KernelS.Mseq3));
                [c,d] = max(KernelS.Mseq3(:,z));
                Cntrpix = [z,d];
            end
            if OnOff == 0
                [i,j] = min(min(KernelS.Mseq3));
                [k,l] = min(KernelS.Mseq3(:,j));
                Cntrpix = [j,l];
            end
            if min(Cntrpix) < 17 || max(Cntrpix) > 46
                adval = 4;
            else adval = 9;
            end
            subplot(1,5,1)
            imagesc(KernelS.Mseq3)
            v = caxis;
            hold on
            subplot(1,5,4)
            imagesc(KernelS.Mseq0)
            caxis(v);
            % colorbar
            hold on
            subplot(1,5,3)
            imagesc(KernelS.Mseq1)
            caxis(v);
            hold on
            subplot(1,5,2)
            imagesc(KernelS.Mseq2)
            caxis(v);
            hold on
            
            RFpixY = (Cntrpix(1)-adval:1:Cntrpix(1)+adval);
            RFpixX = (Cntrpix(2)-adval:1:Cntrpix(2)+adval);
            RF = KernelS.Mseq3(RFpixX,RFpixY);
            [f,z] = max(max(RF));
            [c,d] = max(RF(:,z));
            ONpix = [z,d];
            [i,j] = min(min(RF));
            [k,l] = min(RF(:,j));
            OFFpix = [j,l];
            
        case 2
            if OnOff == 1
                [f,z] = max(max(KernelS.Mseq2));
                [c,d] = max(KernelS.Mseq2(:,z));
                Cntrpix = [z,d];
            end
            if OnOff == 0
                [i,j] = min(min(KernelS.Mseq2));
                [k,l] = min(KernelS.Mseq2(:,j));
                Cntrpix = [j,l];
            end
            if min(Cntrpix) < 17 || max(Cntrpix) > 46
                adval = 4;
            else adval = 9;
            end
            subplot(1,5,2)
            imagesc(KernelS.Mseq2)
            v = caxis;
            hold on
            subplot(1,5,1)
            imagesc(KernelS.Mseq3)
            caxis(v);
            hold on
            subplot(1,5,4)
            imagesc(KernelS.Mseq0)
            caxis(v);
            % colorbar
            hold on
            subplot(1,5,3)
            imagesc(KernelS.Mseq1)
            caxis(v);
            hold on
            
            RFpixY = (Cntrpix(1)-adval:1:Cntrpix(1)+adval);
            RFpixX = (Cntrpix(2)-adval:1:Cntrpix(2)+adval);
            RF = KernelS.Mseq2(RFpixX,RFpixY);
            [f,z] = max(max(RF));
            [c,d] = max(RF(:,z));
            ONpix = [z,d];
            [i,j] = min(min(RF));
            [k,l] = min(RF(:,j));
            OFFpix = [j,l];
            
        case 3
            if OnOff == 1
                [f,z] = max(max(KernelS.Mseq1));
                [c,d] = max(KernelS.Mseq1(:,z));
                Cntrpix = [z,d];
            end
            if OnOff == 0
                [i,j] = min(min(KernelS.Mseq1));
                [k,l] = min(KernelS.Mseq1(:,j));
                Cntrpix = [j,l];
            end
            if min(Cntrpix) < 17 || max(Cntrpix) > 46
                adval = 4;
            else adval = 9;
            end
            
            subplot(1,5,1)
            imagesc(KernelS.Mseq3)
            v = caxis;
            hold on
            subplot(1,5,2)
            imagesc(KernelS.Mseq2)
            caxis(v);
            hold on
            subplot(1,5,4)
            imagesc(KernelS.Mseq0)
            caxis(v);
            % colorbar
            hold on
            subplot(1,5,3)
            imagesc(KernelS.Mseq1)
            caxis(v);
            hold on
            
            RFpixY = (Cntrpix(1)-adval:1:Cntrpix(1)+adval);
            RFpixX = (Cntrpix(2)-adval:1:Cntrpix(2)+adval);
            RF = KernelS.Mseq1(RFpixX,RFpixY);
            [f,z] = max(max(RF));
            [c,d] = max(RF(:,z));
            ONpix = [z,d];
            [i,j] = min(min(RF));
            [k,l] = min(RF(:,j));
            OFFpix = [j,l];
            
        case 4
            if OnOff == 1
                [f,z] = max(max(KernelS.Mseq0));
                [c,d] = max(KernelS.Mseq0(:,z));
                Cntrpix = [z,d];
            end
            if OnOff == 0
                [i,j] = min(min(KernelS.Mseq0));
                [k,l] = min(KernelS.Mseq0(:,j));
                Cntrpix = [j,l];
            end
            if min(Cntrpix) < 17 || max(Cntrpix) > 46
                adval = 4;
            else adval = 9;
            end
            
            subplot(1,5,4)
            imagesc(KernelS.Mseq0)
            v = caxis;
            % colorbar
            hold on
            subplot(1,5,1)
            imagesc(KernelS.Mseq3)
            caxis(v);
            hold on
            subplot(1,5,2)
            imagesc(KernelS.Mseq2)
            caxis(v);
            hold on
            subplot(1,5,3)
            imagesc(KernelS.Mseq1)
            caxis(v);
            hold on
            
            RFpixY = (Cntrpix(1)-adval:1:Cntrpix(1)+adval);
            RFpixX = (Cntrpix(2)-adval:1:Cntrpix(2)+adval);
            RF = KernelS.Mseq0(RFpixX,RFpixY);
            [f,z] = max(max(RF));
            [c,d] = max(RF(:,z));
            ONpix = [z,d];
            [i,j] = min(min(RF));
            [k,l] = min(RF(:,j));
            OFFpix = [j,l];
    end
    
    tempRF = cat(3,KernelS.Mseq4(RFpixX,RFpixY),KernelS.Mseq3(RFpixX,RFpixY),KernelS.Mseq2(RFpixX,RFpixY),KernelS.Mseq1(RFpixX,RFpixY),KernelS.Mseq0(RFpixX,RFpixY),KernelS.MseqN1(RFpixX,RFpixY));
    xaxis = [-4*FPT*10 -3*FPT*10 -2*FPT*10 -10*FPT 0 10*FPT];
    ONImpRes = tempRF(ONpix(1),ONpix(2),:);
    ONImpRes = reshape(ONImpRes,[1 6]);
    OFFImpRes = tempRF(OFFpix(1),OFFpix(2),:);
    OFFImpRes = reshape(OFFImpRes,[1 6]);
    subplot(1,5,5), plot(xaxis, ONImpRes,'r')
    hold on
    subplot(1,5,5), plot(xaxis, OFFImpRes,'b')
    %     cftool(xaxis,ONImpRes);
    %     cftool(xaxis,OFFImpRes);
    %     pause
    data(datanum).OnImpRes(unitnum,:) = ONImpRes;
    data(datanum).OffImpRes(unitnum,:) = OFFImpRes;
    
    mnRF = mean(mean(RF));
    stdRF = std(std(RF));
    hicut = mnRF + (2*stdRF);
    locut = mnRF - (2*stdRF);
    hipix = find(RF > hicut);
    hival = RF(hipix);
    lopix = find(RF < locut);
    loval = RF(lopix);
    hiRF = mnRF * ones(size(RF));
    loRF = mnRF * ones(size(RF));
    hiRF(hipix) = hival;
    loRF(lopix) = loval;
    
    LEDYorN = str2double(data(datanum).results{7,2});
    switch LEDYorN
        case 0
            if OnOff == 1
                data(datanum).cRFsizeNLED = length(hipix) * degperpix;
                data(datanum).cRFmagNLED = mean(hival);
                data(datanum).xRFsizeNLED = length(lopix) * degperpix;
                data(datanum).xRFmagNLED = mean(loval);
            elseif OnOff == 0
                data(datanum).cRFsizeNLED = length(lopix) * degperpix;
                data(datanum).cRFmagNLED = mean(loval);
                data(datanum).xRFsizeNLED = length(hipix) * degperpix;
                data(datanum).xRFmagNLED = mean(hival);
            end
            
            figure
            subplot(1,2,1), imagesc(hiRF)
            hold on
            subplot(1,2,2), imagesc(loRF)
            if adval < 9
                background = mnRF * ones([19 19]);
                background(6:14,6:14) = RF;
                %NLEDRFs(:,:,q) = background;
            else
                %NLEDRFs(:,:,q) = RF;
            end
        case 1
            if OnOff == 1
                data(datanum).cRFsizeYLED = length(hipix) * degperpix;
                data(datanum).cRFmagYLED = mean(hival);
                data(datanum).xRFsizeYLED = length(lopix) * degperpix;
                data(datanum).xRFmagYLED = mean(loval);
            elseif OnOff == 0
                data(datanum).cRFsizeYLED = length(lopix) * degperpix;
                data(datanum).cRFmagYLED = mean(loval);
                data(datanum).xRFsizeYLED = length(hipix) * degperpix;
                data(datanum).xRFmagYLED = mean(hival);
            end
          
                figure
                subplot(1,2,1), imagesc(hiRF)
                hold on
                subplot(1,2,2), imagesc(loRF)
            if adval < 9
                background = mnRF * ones([19 19]);
                background(6:14,6:14) = RF;
                %YLEDRFs(:,:,q) = background;
            else
                %YLEDRFs(:,:,q) = RF;
            end
    end

    save([path datafile],'data','filelist','channels','-mat')
end



% for r = 1:length(GoodUnitBs(:,1))
%     datanum = GoodUnitBs(r,1);
%     unitnum = GoodUnitBs(r,2) - length(channels);
%     FPT = str2double(data(datanum).results{4,2}) / 10;
%     kB = data(datanum).kernelBs(:,:,unitnum);
%     KernelS.MseqN1 = interp2(reshape(kB(:,1),16,16),2);
%     KernelS.Mseq0 = interp2(reshape(kB(:,2),16,16),2);
%     KernelS.Mseq1 = interp2(reshape(kB(:,3),16,16),2);
%     KernelS.Mseq2 = interp2(reshape(kB(:,4),16,16),2);
%     KernelS.Mseq3 = interp2(reshape(kB(:,5),16,16),2);
%     KernelS.Mseq4 = interp2(reshape(kB(:,6),16,16),2);
%
%     scrsz = get(groot,'ScreenSize');
%     figure('OuterPosition',[1 scrsz(4)/3 scrsz(3)/1.25 scrsz(4)/3])
%     subplot(1,5,4)
%     imagesc(KernelS.Mseq0)
%     hold on
%     subplot(1,5,3)
%     imagesc(KernelS.Mseq1)
%     hold on
%     subplot(1,5,2)
%     imagesc(KernelS.Mseq2)
%     hold on
%     subplot(1,5,1)
%     imagesc(KernelS.Mseq3)
%     hold on
%
%     if isempty(PeakFrames) == 1
%     name = 'Enter frame for peak response and ON or OFF';
%     prompt = {'Peak Resp Frame', 'ON(1) or OFF(0)'};
%     numlines = 1;
%     defaultparams = {'2','0'};
%     params = inputdlg(prompt,name,numlines,defaultparams);
%     peakFrame = str2double(params{1});
%     OnOff = str2double(params{2});
%     else peakFrame = PeakFrameBs(r,1);
%         OnOff = PeakFrameBs(r,2);
%     end
%
%     switch peakFrame
%         case 1
%             if OnOff == 1
%             [f,z] = max(max(KernelS.Mseq3));
%             [c,d] = max(KernelS.Mseq3(:,z));
%             Cntrpix = [z,d];
%             end
%             if OnOff == 0
%             [i,j] = min(min(KernelS.Mseq3));
%             [k,l] = min(KernelS.Mseq3(:,j));
%             Cntrpix = [j,l];
%             end
%             if min(Cntrpix) < 10 || max(Cntrpix) > 52
%                 adval = 4;
%             else adval = 9;
%             end
%             RFpixY = (Cntrpix(1)-adval:1:Cntrpix(1)+adval);
%             RFpixX = (Cntrpix(2)-adval:1:Cntrpix(2)+adval);
%             RF = KernelS.Mseq3(RFpixX,RFpixY);
%             [f,z] = max(max(RF));
%             [c,d] = max(RF(:,z));
%             ONpix = [z,d];
%             [i,j] = min(min(RF));
%             [k,l] = min(RF(:,j));
%             OFFpix = [j,l];
%
%         case 2
%             if OnOff == 1
%             [f,z] = max(max(KernelS.Mseq2));
%             [c,d] = max(KernelS.Mseq2(:,z));
%             Cntrpix = [z,d];
%             end
%             if OnOff == 0
%             [i,j] = min(min(KernelS.Mseq2));
%             [k,l] = min(KernelS.Mseq2(:,j));
%             Cntrpix = [j,l];
%             end
%             if min(Cntrpix) < 10 || max(Cntrpix) > 52
%                 adval = 4;
%             else adval = 9;
%             end
%             RFpixY = (Cntrpix(1)-adval:1:Cntrpix(1)+adval);
%             RFpixX = (Cntrpix(2)-adval:1:Cntrpix(2)+adval);
%             RF = KernelS.Mseq2(RFpixX,RFpixY);
%             [f,z] = max(max(RF));
%             [c,d] = max(RF(:,z));
%             ONpix = [z,d];
%             [i,j] = min(min(RF));
%             [k,l] = min(RF(:,j));
%             OFFpix = [j,l];
%
%         case 3
%             if OnOff == 1
%             [f,z] = max(max(KernelS.Mseq1));
%             [c,d] = max(KernelS.Mseq1(:,z));
%             Cntrpix = [z,d];
%             end
%             if OnOff == 0
%             [i,j] = min(min(KernelS.Mseq1));
%             [k,l] = min(KernelS.Mseq1(:,j));
%             Cntrpix = [j,l];
%             end
%             if min(Cntrpix) < 10 || max(Cntrpix) > 52
%                 adval = 4;
%             else adval = 9;
%             end
%             RFpixY = (Cntrpix(1)-adval:1:Cntrpix(1)+adval);
%             RFpixX = (Cntrpix(2)-adval:1:Cntrpix(2)+adval);
%             RF = KernelS.Mseq1(RFpixX,RFpixY);
%             [f,z] = max(max(RF));
%             [c,d] = max(RF(:,z));
%             ONpix = [z,d];
%             [i,j] = min(min(RF));
%             [k,l] = min(RF(:,j));
%             OFFpix = [j,l];
%
%         case 4
%             if OnOff == 1
%             [f,z] = max(max(KernelS.Mseq0));
%             [c,d] = max(KernelS.Mseq0(:,z));
%             Cntrpix = [z,d];
%             end
%             if OnOff == 0
%             [i,j] = min(min(KernelS.Mseq0));
%             [k,l] = min(KernelS.Mseq0(:,j));
%             Cntrpix = [j,l];
%             end
%             if min(Cntrpix) < 10 || max(Cntrpix) > 52
%                 adval = 4;
%             else adval = 9;
%             end
%             RFpixY = (Cntrpix(1)-adval:1:Cntrpix(1)+adval);
%             RFpixX = (Cntrpix(2)-adval:1:Cntrpix(2)+adval);
%             RF = KernelS.Mseq0(RFpixX,RFpixY);
%             [f,z] = max(max(RF));
%             [c,d] = max(RF(:,z));
%             ONpix = [z,d];
%             [i,j] = min(min(RF));
%             [k,l] = min(RF(:,j));
%             OFFpix = [j,l];
%     end
%
%     tempRF = cat(3,KernelS.Mseq4(RFpixX,RFpixY),KernelS.Mseq3(RFpixX,RFpixY),KernelS.Mseq2(RFpixX,RFpixY),KernelS.Mseq1(RFpixX,RFpixY),KernelS.Mseq0(RFpixX,RFpixY),KernelS.MseqN1(RFpixX,RFpixY));
%     xaxis = [-4*FPT*10 -3*FPT*10 -2*FPT*10 -10*FPT 0 10*FPT];
%     ONImpRes = tempRF(ONpix(1),ONpix(2),:);
%     ONImpRes = reshape(ONImpRes,[1 6]);
%     OFFImpRes = tempRF(OFFpix(1),OFFpix(2),:);
%     OFFImpRes = reshape(OFFImpRes,[1 6]);
%     subplot(1,5,5), plot(xaxis, ONImpRes,'r')
%     hold on
%     subplot(1,5,5), plot(xaxis, OFFImpRes,'b')
%     cftool(xaxis,ONImpRes);
%     cftool(xaxis,OFFImpRes);
%     pause
% end



