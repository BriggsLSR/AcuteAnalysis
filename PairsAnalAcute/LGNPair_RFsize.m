
function RFpairinfo= LGNPair_RFsize(data)
%mseq and impulse response calculation for good units
%Calculates RF Size, center-center distance, etc. for 2 LGN cells
%separate array
% name = 'Enter number mseq pairs';
% prompt = {'number of pairs'};
% numlines = 1;
% defaultparams = {'1'};
% params = inputdlg(prompt,name,numlines,defaultparams);
% numcells = str2num(params{1});
% 
numcells=1;

for q = 1:numcells
    RF = []; hipix = []; hival = []; lopix = []; loval = []; hiRF = []; loRF = [];
    
  
    name2 = 'Enter Recording sessions and units';
    prompt2 = {'Recording Session ','LGNUnits','A=1,B=2,C=3',};
    numlines = 1;
    defaultparams2 = {'[1]','[6 6]','[1 2]' };
    params2 = inputdlg(prompt2,name2,numlines,defaultparams2);
    r = str2num(params2{1});
    unitLGN = str2num(params2{2});
    LGNAorB = str2num(params2{3});

    
    switch LGNAorB(1)
        case 1
            kA = data(r(1)).kernelAs(:,:,unitLGN(1));
        case 2
            kA = data(r(1)).kernelBs(:,:,unitLGN(1));
        case 3
            kA=data(r(1)).kernelCs(:,:,unitLGN(1));
    end
    
    KernelS.Mseq0 = interp2(reshape(kA(:,2),16,16),2);
    KernelS.Mseq1 = interp2(reshape(kA(:,3),16,16),2);
    KernelS.Mseq2 = interp2(reshape(kA(:,4),16,16),2);
    KernelS.Mseq3 = interp2(reshape(kA(:,5),16,16),2);
    
   
    
scrsz = get(groot,'ScreenSize');
figure('OuterPosition',[1 scrsz(4)/3 scrsz(3)/1.25 scrsz(4)/3])
subplot(1,4,4), imagesc(KernelS.Mseq0)
hold on
subplot(1,4,3), imagesc(KernelS.Mseq1)
hold on
subplot(1,4,2), imagesc(KernelS.Mseq2)
hold on
subplot(1,4,1), imagesc(KernelS.Mseq3)
    
    name = 'Enter frame for peak response and ON or OFF';
    prompt = {'Peak Resp Frame', 'ON(1) or OFF(0)'};
    numlines = 1;
    defaultparams = {'2','0'};
    params = inputdlg(prompt,name,numlines,defaultparams);
    peakFrame = str2double(params{1});
    OnOff(q) = str2double(params{2});

    switch peakFrame
        case 1
            if OnOff(q) == 1
                [f,z] = max(max(KernelS.Mseq3));
                [c,d] = max(KernelS.Mseq3(:,z));
                Cntrpix = [z,d];
            end
            if OnOff(q) == 0
                [i,j] = min(min(KernelS.Mseq3));
                [k,l] = min(KernelS.Mseq3(:,j));
                Cntrpix = [j,l];
            end
            
            if min(Cntrpix) < 10 || max(Cntrpix) > 52
                adval = 4;
            else adval = 9;
            end
            RFpixY = (Cntrpix(1)-adval:1:Cntrpix(1)+adval);
            RFpixX = (Cntrpix(2)-adval:1:Cntrpix(2)+adval);
            RF = KernelS.Mseq3(RFpixX,RFpixY);
            
        case 2
            if OnOff(q) == 1
                [f,z] = max(max(KernelS.Mseq2));
                [c,d] = max(KernelS.Mseq2(:,z));
                Cntrpix = [z,d];
            end
            if OnOff(q) == 0
                [i,j] = min(min(KernelS.Mseq2));
                [k,l] = min(KernelS.Mseq2(:,j));
                Cntrpix = [j,l];
            end
            
            if min(Cntrpix) < 10 || max(Cntrpix) > 52
                adval = 4;
            else adval = 9;
            end
            RFpixY = (Cntrpix(1)-adval:1:Cntrpix(1)+adval);
            RFpixX = (Cntrpix(2)-adval:1:Cntrpix(2)+adval);
            RFpixY=RFpixY(RFpixY<=61);
            RFpixX=RFpixX(RFpixX<=61);
            RF = KernelS.Mseq2(RFpixX,RFpixY);
            
        case 3
            if OnOff(q) == 1
                [f,z] = max(max(KernelS.Mseq1));
                [c,d] = max(KernelS.Mseq1(:,z));
                Cntrpix = [z,d];
            end
            if OnOff(q) == 0
                [i,j] = min(min(KernelS.Mseq1));
                [k,l] = min(KernelS.Mseq1(:,j));
                Cntrpix = [j,l];
            end
            
            if min(Cntrpix) < 10 || max(Cntrpix) > 52
                adval = 4;
            else adval = 9;
            end
            RFpixY = (Cntrpix(1)-adval:1:Cntrpix(1)+adval);
            RFpixX = (Cntrpix(2)-adval:1:Cntrpix(2)+adval);
            RFpixY=RFpixY(RFpixY<=61);
            RFpixX=RFpixX(RFpixX<=61);
            RF = KernelS.Mseq1(RFpixX,RFpixY);
            
        case 4
            if OnOff(q) == 1
                [f,z] = max(max(KernelS.Mseq0));
                [c,d] = max(KernelS.Mseq0(:,z));
                Cntrpix = [z,d];
            end
            if OnOff(q) == 0
                [i,j] = min(min(KernelS.Mseq0));
                [k,l] = min(KernelS.Mseq0(:,j));
                Cntrpix = [j,l];
            end
            
            if min(Cntrpix) < 10 || max(Cntrpix) > 52
                adval = 4;
            else adval = 9;
            end
            RFpixY = (Cntrpix(1)-adval:1:Cntrpix(1)+adval);
            RFpixX = (Cntrpix(2)-adval:1:Cntrpix(2)+adval);
            RF = KernelS.Mseq0(RFpixX,RFpixY);
    end
    mnRF = mean(mean(RF));
    stdRF = std(std(RF));
    hicut = mnRF + (1.5*stdRF);
    locut = mnRF - (1.5*stdRF);
    hipix = find(RF > hicut);
    hival = RF(hipix);
    lopix = find(RF < locut);
    loval = RF(lopix);
    
    if OnOff(q) == 1
        cRFsizeYLED(q) = length(hipix);
        cRFmagYLED(q) = mean(hival);
        xRFsizeYLED(q) = length(lopix);
        xRFmagYLED(q) = mean(loval);
        LGNRFpix=hipix;
    elseif OnOff(q) == 0
        cRFsizeYLED(q) = length(lopix);
        cRFmagYLED(q) = mean(loval);
        xRFsizeYLED(q) = length(hipix);
        xRFmagYLED(q) = mean(hival);
        LGNRFpix=lopix;
    end
    
    hiRF = mnRF * ones(size(RF));
    loRF = mnRF * ones(size(RF));
    hiRF(hipix) = hival;
    loRF(lopix) = loval;
%     if adval < 9
%         background = mnRF * ones([19 19]);
%         background(6:14,6:14) = RF;
%         YLEDRFs(:,:,q) = background;
%     else
        YLEDRFs(:,:,q) = RF;
%     end
    
    LGNCntrpixYLED=Cntrpix;
    LGNRFpixXY=RFpixX;
    LGNRFpixYY=RFpixY;
    
 %%YLED Neuron 2
      switch LGNAorB(2)
        case 1
            kA = data(r(1)).kernelAs(:,:,unitLGN(2));
        case 2
            kA = data(r(1)).kernelBs(:,:,unitLGN(2));
        case 3
            kA=data(r(1)).kernelCs(:,:,unitLGN(2));
      end
    
    KernelS.Mseq0 = interp2(reshape(kA(:,2),16,16),2);
    KernelS.Mseq1 = interp2(reshape(kA(:,3),16,16),2);
    KernelS.Mseq2 = interp2(reshape(kA(:,4),16,16),2);
    KernelS.Mseq3 = interp2(reshape(kA(:,5),16,16),2);
    
  
    
scrsz = get(groot,'ScreenSize');
figure('OuterPosition',[1 scrsz(4)/3 scrsz(3)/1.25 scrsz(4)/3])
subplot(1,4,4), imagesc(KernelS.Mseq0)
hold on
subplot(1,4,3), imagesc(KernelS.Mseq1)
hold on
subplot(1,4,2), imagesc(KernelS.Mseq2)
hold on
subplot(1,4,1), imagesc(KernelS.Mseq3)
    
    name = 'Enter frame for peak response and ON or OFF';
    prompt = {'Peak Resp Frame', 'ON(1) or OFF(0)'};
    numlines = 1;
    defaultparams = {'2','0'};
    params = inputdlg(prompt,name,numlines,defaultparams);
    peakFrame = str2double(params{1});
    OnOff(q) = str2double(params{2});

    switch peakFrame
        case 1
            if OnOff(q) == 1
                [f,z] = max(max(KernelS.Mseq3));
                [c,d] = max(KernelS.Mseq3(:,z));
                Cntrpix = [z,d];
            end
            if OnOff(q) == 0
                [i,j] = min(min(KernelS.Mseq3));
                [k,l] = min(KernelS.Mseq3(:,j));
                Cntrpix = [j,l];
            end
            
            if min(Cntrpix) < 10 || max(Cntrpix) > 52
                adval = 4;
            else adval = 9;
            end
            RFpixY = (Cntrpix(1)-adval:1:Cntrpix(1)+adval);
            RFpixX = (Cntrpix(2)-adval:1:Cntrpix(2)+adval);
            RF = KernelS.Mseq3(RFpixX,RFpixY);
            
        case 2
            if OnOff(q) == 1
                [f,z] = max(max(KernelS.Mseq2));
                [c,d] = max(KernelS.Mseq2(:,z));
                Cntrpix = [z,d];
            end
            if OnOff(q) == 0
                [i,j] = min(min(KernelS.Mseq2));
                [k,l] = min(KernelS.Mseq2(:,j));
                Cntrpix = [j,l];
            end
            
            if min(Cntrpix) < 10 || max(Cntrpix) > 52
                adval = 4;
            else adval = 9;
            end
            RFpixY = (Cntrpix(1)-adval:1:Cntrpix(1)+adval);
            RFpixX = (Cntrpix(2)-adval:1:Cntrpix(2)+adval);
            RFpixY=RFpixY(RFpixY<=61);
            RFpixX=RFpixX(RFpixX<=61);
            RF = KernelS.Mseq2(RFpixX,RFpixY);
            
        case 3
            if OnOff(q) == 1
                [f,z] = max(max(KernelS.Mseq1));
                [c,d] = max(KernelS.Mseq1(:,z));
                Cntrpix = [z,d];
            end
            if OnOff(q) == 0
                [i,j] = min(min(KernelS.Mseq1));
                [k,l] = min(KernelS.Mseq1(:,j));
                Cntrpix = [j,l];
            end
            
            if min(Cntrpix) < 10 || max(Cntrpix) > 52
                adval = 4;
            else adval = 9;
            end
            RFpixY = (Cntrpix(1)-adval:1:Cntrpix(1)+adval);
            RFpixX = (Cntrpix(2)-adval:1:Cntrpix(2)+adval);
            RFpixY=RFpixY(RFpixY<=61);
            RFpixX=RFpixX(RFpixX<=61);
            RF = KernelS.Mseq1(RFpixX,RFpixY);
            
        case 4
            if OnOff(q) == 1
                [f,z] = max(max(KernelS.Mseq0));
                [c,d] = max(KernelS.Mseq0(:,z));
                Cntrpix = [z,d];
            end
            if OnOff(q) == 0
                [i,j] = min(min(KernelS.Mseq0));
                [k,l] = min(KernelS.Mseq0(:,j));
                Cntrpix = [j,l];
            end
            
            if min(Cntrpix) < 10 || max(Cntrpix) > 52
                adval = 4;
            else adval = 9;
            end
            RFpixY = (Cntrpix(1)-adval:1:Cntrpix(1)+adval);
            RFpixX = (Cntrpix(2)-adval:1:Cntrpix(2)+adval);
            RF = KernelS.Mseq0(RFpixX,RFpixY);
    end
    mnRF = mean(mean(RF));
    stdRF = std(std(RF));
    hicut = mnRF + (1.5*stdRF);
    locut = mnRF - (1.5*stdRF);
    hipix = find(RF > hicut);
    hival = RF(hipix);
    lopix = find(RF < locut);
    loval = RF(lopix);
    
    if OnOff(q) == 1
        cRFsizeYLED(q) = length(hipix);
        cRFmagYLED(q) = mean(hival);
        xRFsizeYLED(q) = length(lopix);
        xRFmagYLED(q) = mean(loval);
        LGN2RFpix=hipix;
        
    elseif OnOff(q) == 0
        cRFsizeYLED(q) = length(lopix);
        cRFmagYLED(q) = mean(loval);
        xRFsizeYLED(q) = length(hipix);
        xRFmagYLED(q) = mean(hival);
       LGN2RFpix=lopix;

    end
    
    hiRF = mnRF * ones(size(RF));
    loRF = mnRF * ones(size(RF));
    hiRF(hipix) = hival;
    loRF(lopix) = loval;
%     if adval < 9
%         background = mnRF * ones([19 19]);
%         background(6:14,6:14) = RF;
%         YLEDRFs(:,:,q) = background;
%     else
        LGN2YLEDRFs(:,:,q) = RF;
%     end
    
    LGN2CntrpixYLED=Cntrpix;
    LGN2RFpixXY=RFpixY;
    LGN2RFpixYY=RFpixX;

%   %% NLED 
%     RF = []; hipix = []; hival = []; lopix = []; loval = []; hiRF = []; loRF = [];
%     npxRF = []; npxhipix = []; npxhival = []; npxlopix = []; npxloval = []; npxhiRF = []; npxloRF = [];
% 
%     switch LGNAorB(2)
%         case 1
%             kA = data(r(2)).kernelAs(:,:,unitLGN(1));
%         case 2
%             kA = data(r(2)).kernelBs(:,:,unitLGN(1));
%         case 3
%             kA=data(r(2)).kernelCs(:,:,unitLGN(1));
%     end
%     KernelS.Mseq0 = interp2(reshape(kA(:,2),16,16),2);
%     KernelS.Mseq1 = interp2(reshape(kA(:,3),16,16),2);
%     KernelS.Mseq2 = interp2(reshape(kA(:,4),16,16),2);
%     KernelS.Mseq3 = interp2(reshape(kA(:,5),16,16),2);
%      
%     
%     %LGN1
%     scrsz = get(groot,'ScreenSize');
% figure('OuterPosition',[1 scrsz(4)/3 scrsz(3)/1.25 scrsz(4)/3])
% subplot(1,5,4)
% imagesc(KernelS.Mseq0)
% hold on
% subplot(1,5,3)
% imagesc(KernelS.Mseq1)
% hold on
% subplot(1,5,2)
% imagesc(KernelS.Mseq2)
% hold on
% subplot(1,5,1)
% imagesc(KernelS.Mseq3)
%     
%         name = 'Enter frame for peak response';
%         prompt = {'Peak Resp Frame'};
%         numlines = 1;
%         defaultparams = {'2'};
%         params = inputdlg(prompt,name,numlines,defaultparams);
%         peakFrame = str2double(params{1});
%     
%     switch peakFrame
%         case 1
%             if OnOff(q) == 1
%                 [f,z] = max(max(KernelS.Mseq3));
%                 [c,d] = max(KernelS.Mseq3(:,z));
%                 Cntrpix = [z,d];
%             end
%             if OnOff(q) == 0
%                 [i,j] = min(min(KernelS.Mseq3));
%                 [k,l] = min(KernelS.Mseq3(:,j));
%                 Cntrpix = [j,l];
%             end
%             
%             if min(Cntrpix) < 10 || max(Cntrpix) > 52
%                 adval = 4;
%             else adval = 9;
%             end
%             RFpixY = (Cntrpix(1)-adval:1:Cntrpix(1)+adval);
%             RFpixX = (Cntrpix(2)-adval:1:Cntrpix(2)+adval);
%             RF = KernelS.Mseq3(RFpixX,RFpixY);
%             
%         case 2
%             if OnOff(q) == 1
%                 [f,z] = max(max(KernelS.Mseq2));
%                 [c,d] = max(KernelS.Mseq2(:,z));
%                 Cntrpix = [z,d];
%             end
%             if OnOff(q) == 0
%                 [i,j] = min(min(KernelS.Mseq2));
%                 [k,l] = min(KernelS.Mseq2(:,j));
%                 Cntrpix = [j,l];
%             end
%             
%             if min(Cntrpix) < 10 || max(Cntrpix) > 52
%                 adval = 4;
%             else adval = 9;
%             end
%             RFpixY = (Cntrpix(1)-adval:1:Cntrpix(1)+adval);
%             RFpixX = (Cntrpix(2)-adval:1:Cntrpix(2)+adval);
%             RFpixY=npxRFpixY(npxRFpixY<=61);
%             RFpixX=npxRFpixX(npxRFpixX<=61);
%             RF = KernelS.Mseq2(RFpixX,RFpixY);
%             
%         case 3
%             if OnOff(q) == 1
%                 [f,z] = max(max(KernelS.Mseq1));
%                 [c,d] = max(KernelS.Mseq1(:,z));
%                 Cntrpix = [z,d];
%             end
%             if OnOff(q) == 0
%                 [i,j] = min(min(KernelS.Mseq1));
%                 [k,l] = min(KernelS.Mseq1(:,j));
%                 Cntrpix = [j,l];
%             end
%             
%             if min(Cntrpix) < 10 || max(Cntrpix) > 52
%                 adval = 4;
%             else adval = 9;
%             end
%             RFpixY = (Cntrpix(1)-adval:1:Cntrpix(1)+adval);
%             RFpixX = (Cntrpix(2)-adval:1:Cntrpix(2)+adval);
%             RFpixY=npxRFpixY(npxRFpixY<=61);
%             RFpixX=npxRFpixX(npxRFpixX<=61);
%             RF = KernelS.Mseq1(RFpixX,RFpixY);
%             
%         case 4
%             if OnOff(q) == 1
%                 [f,z] = max(max(KernelS.Mseq0));
%                 [c,d] = max(KernelS.Mseq0(:,z));
%                 Cntrpix = [z,d];
%             end
%             if OnOff(q) == 0
%                 [i,j] = min(min(KernelS.Mseq0));
%                 [k,l] = min(KernelS.Mseq0(:,j));
%                 Cntrpix = [j,l];
%             end
%             
%             if min(Cntrpix) < 10 || max(Cntrpix) > 52
%                 adval = 4;
%             else adval = 9;
%             end
%             RFpixY = (Cntrpix(1)-adval:1:Cntrpix(1)+adval);
%             RFpixX = (Cntrpix(2)-adval:1:Cntrpix(2)+adval);
%             RF = KernelS.Mseq0(RFpixX,RFpixY);
%     end
%     
%     mnRF = mean(mean(RF));
%     stdRF = std(std(RF));
%     hicut = mnRF + (2*stdRF);
%     locut = mnRF - (2*stdRF);
%     hipix = find(RF > hicut);
%     hival = RF(hipix);
%     lopix = find(RF < locut);
%     loval = RF(lopix);
%     
%     if OnOff(q) == 0
%         cRFsizeNLED(q) = length(hipix);
%         cRFmagNLED(q) = mean(hival);
%         xRFsizeNLED(q) = length(lopix);
%         xRFmagNLED(q) = mean(loval);
%     elseif OnOff(q) == 1
%         cRFsizeNLED(q) = length(lopix);
%         cRFmagNLED(q) = mean(loval);
%         xRFsizeNLED(q) = length(hipix);
%         xRFmagNLED(q) = mean(hival);
%     end
%     
%     hiRF = mnRF * ones(size(RF));
%     loRF = mnRF * ones(size(RF));
%     hiRF(hipix) = hival;
%     loRF(lopix) = loval;
%     
% %     figure
% %     subplot(1,2,1), imagesc(hiRF)
% %     hold on
% %     subplot(1,2,2), imagesc(loRF)
% %     if adval < 9
% %         background = mnRF * ones([19 19]);
% %         background(6:14,6:14) = RF;
% %         NLEDRFs(:,:,q) = background;
% %     else
%         NLEDRFs(:,:,q) = RF;
%         %     end
%         LGNCntrpixNLED=Cntrpix;
%         LGNRFpixXN=RFpixX;
%         LGNRFpixYN=RFpixY;
%         RF = []; hipix = []; hival = []; lopix = []; loval = []; hiRF = []; loRF = [];
%         npxRF = []; npxhipix = []; npxhival = []; npxlopix = []; npxloval = []; npxhiRF = []; npxloRF = [];
%         
%     
%     %LGN2
%     switch LGNAorB
%         case 1
%             kA = data(r(2)).kernelAs(:,:,unitLGN(2));
%         case 2
%             kA = data(r(2)).kernelBs(:,:,unitLGN(2));
%         case 3
%             kA=data(r(2)).kernelCs(:,:,unitLGN(2));
%     end
%     KernelS.Mseq0 = interp2(reshape(kA(:,2),16,16),2);
%     KernelS.Mseq1 = interp2(reshape(kA(:,3),16,16),2);
%     KernelS.Mseq2 = interp2(reshape(kA(:,4),16,16),2);
%     KernelS.Mseq3 = interp2(reshape(kA(:,5),16,16),2);
%      
%     
%  
%     scrsz = get(groot,'ScreenSize');
% figure('OuterPosition',[1 scrsz(4)/3 scrsz(3)/1.25 scrsz(4)/3])
% subplot(1,5,4)
% imagesc(KernelS.Mseq0)
% hold on
% subplot(1,5,3)
% imagesc(KernelS.Mseq1)
% hold on
% subplot(1,5,2)
% imagesc(KernelS.Mseq2)
% hold on
% subplot(1,5,1)
% imagesc(KernelS.Mseq3)
%     
%         name = 'Enter frame for peak response';
%         prompt = {'Peak Resp Frame'};
%         numlines = 1;
%         defaultparams = {'2'};
%         params = inputdlg(prompt,name,numlines,defaultparams);
%         peakFrame = str2double(params{1});
%     
%     switch peakFrame
%         case 1
%             if OnOff(q) == 1
%                 [f,z] = max(max(KernelS.Mseq3));
%                 [c,d] = max(KernelS.Mseq3(:,z));
%                 Cntrpix = [z,d];
%             end
%             if OnOff(q) == 0
%                 [i,j] = min(min(KernelS.Mseq3));
%                 [k,l] = min(KernelS.Mseq3(:,j));
%                 Cntrpix = [j,l];
%             end
%             
%             if min(Cntrpix) < 10 || max(Cntrpix) > 52
%                 adval = 4;
%             else adval = 9;
%             end
%             RFpixY = (Cntrpix(1)-adval:1:Cntrpix(1)+adval);
%             RFpixX = (Cntrpix(2)-adval:1:Cntrpix(2)+adval);
%             RF = KernelS.Mseq3(RFpixX,RFpixY);
%             
%         case 2
%             if OnOff(q) == 1
%                 [f,z] = max(max(KernelS.Mseq2));
%                 [c,d] = max(KernelS.Mseq2(:,z));
%                 Cntrpix = [z,d];
%             end
%             if OnOff(q) == 0
%                 [i,j] = min(min(KernelS.Mseq2));
%                 [k,l] = min(KernelS.Mseq2(:,j));
%                 Cntrpix = [j,l];
%             end
%             
%             if min(Cntrpix) < 10 || max(Cntrpix) > 52
%                 adval = 4;
%             else adval = 9;
%             end
%             RFpixY = (Cntrpix(1)-adval:1:Cntrpix(1)+adval);
%             RFpixX = (Cntrpix(2)-adval:1:Cntrpix(2)+adval);
%             RFpixY=npxRFpixY(npxRFpixY<=61);
%             RFpixX=npxRFpixX(npxRFpixX<=61);
%             RF = KernelS.Mseq2(RFpixX,RFpixY);
%             
%         case 3
%             if OnOff(q) == 1
%                 [f,z] = max(max(KernelS.Mseq1));
%                 [c,d] = max(KernelS.Mseq1(:,z));
%                 Cntrpix = [z,d];
%             end
%             if OnOff(q) == 0
%                 [i,j] = min(min(KernelS.Mseq1));
%                 [k,l] = min(KernelS.Mseq1(:,j));
%                 Cntrpix = [j,l];
%             end
%             
%             if min(Cntrpix) < 10 || max(Cntrpix) > 52
%                 adval = 4;
%             else adval = 9;
%             end
%             RFpixY = (Cntrpix(1)-adval:1:Cntrpix(1)+adval);
%             RFpixX = (Cntrpix(2)-adval:1:Cntrpix(2)+adval);
%             RFpixY=npxRFpixY(npxRFpixY<=61);
%             RFpixX=npxRFpixX(npxRFpixX<=61);
%             RF = KernelS.Mseq1(RFpixX,RFpixY);
%             
%         case 4
%             if OnOff(q) == 1
%                 [f,z] = max(max(KernelS.Mseq0));
%                 [c,d] = max(KernelS.Mseq0(:,z));
%                 Cntrpix = [z,d];
%             end
%             if OnOff(q) == 0
%                 [i,j] = min(min(KernelS.Mseq0));
%                 [k,l] = min(KernelS.Mseq0(:,j));
%                 Cntrpix = [j,l];
%             end
%             
%             if min(Cntrpix) < 10 || max(Cntrpix) > 52
%                 adval = 4;
%             else adval = 9;
%             end
%             RFpixY = (Cntrpix(1)-adval:1:Cntrpix(1)+adval);
%             RFpixX = (Cntrpix(2)-adval:1:Cntrpix(2)+adval);
%             RF = KernelS.Mseq0(RFpixX,RFpixY);
%     end
%     
%     mnRF = mean(mean(RF));
%     stdRF = std(std(RF));
%     hicut = mnRF + (2*stdRF);
%     locut = mnRF - (2*stdRF);
%     hipix = find(RF > hicut);
%     hival = RF(hipix);
%     lopix = find(RF < locut);
%     loval = RF(lopix);
%     
%     if OnOff(q) == 0
%         cRFsizeNLED(q) = length(hipix);
%         cRFmagNLED(q) = mean(hival);
%         xRFsizeNLED(q) = length(lopix);
%         xRFmagNLED(q) = mean(loval);
%     elseif OnOff(q) == 1
%         cRFsizeNLED(q) = length(lopix);
%         cRFmagNLED(q) = mean(loval);
%         xRFsizeNLED(q) = length(hipix);
%         xRFmagNLED(q) = mean(hival);
%     end
%     
%     hiRF = mnRF * ones(size(RF));
%     loRF = mnRF * ones(size(RF));
%     hiRF(hipix) = hival;
%     loRF(lopix) = loval;
%     
% %     figure
% %     subplot(1,2,1), imagesc(hiRF)
% %     hold on
% %     subplot(1,2,2), imagesc(loRF)
% %     if adval < 9
% %         background = mnRF * ones([19 19]);
% %         background(6:14,6:14) = RF;
% %         NLEDRFs(:,:,q) = background;
% %     else
%         LGN2NLEDRFs(:,:,q) = RF;
% %     end
%    LGN2CntrpixNLED=Cntrpix;
% LGN2RFpixXN=RFpixX;
%     LGN2RFpixYN=RFpixY;
    
    
%%Pair comparison
%centDistNLED=sqrt(((LGN2PixNLED(1)-LGNCntrpixNLED(1))^2)+((LGNCntrPixNLED(2)-LGNCntrpixNLED(2))^2));
centDistYLED=sqrt(((LGN2CntrpixYLED(1)-LGNCntrpixYLED(1))^2)+((LGN2CntrpixYLED(2)-LGNCntrpixYLED(2))^2));

%RFpairinfo.LGN2CntrN=LGN2CntrPixNLED;
RFpairinfo.LGN2CntrY=LGN2CntrpixYLED;
%RFpairinfo.LGNCntrN=LGNCntrpixNLED;
RFpairinfo.LGNCntrY=LGNCntrpixYLED;
%RFpairinfo.DistN=centDistNLED;
RFpairinfo.DistY=centDistYLED;
%RFpairinfo.LGNRFN=NLEDRFs;
RFpairinfo.LGNRFY=YLEDRFs;
%RFpairinfo.LGN2RFN=LGN2NLEDRFs;
RFpairinfo.LGN2RFY=LGN2YLEDRFs;
RFpairinfo.LGNRFpixXY=LGNRFpixXY;
RFpairinfo.LGNRFpixYY=LGNRFpixYY;
%RFpairinfo.LGNRFpixXN=LGNRFpixXN;
%RFpairinfo.LGNRFpixYN=LGNRFpixYN;
RFpairinfo.LGN2RFpixXY=LGN2RFpixXY;
RFpairinfo.LGN2RFpixYY=LGN2RFpixYY;
%RFpairinfo.LGN2RFpixXN=LGN2RFpixXN;
%RFpairinfo.LGN2RFpixYN=LGN2RFpixYN;
RFpairinfo.LGNRFpix=LGNRFpix;
RFpairinfo.LGN2RFpix=LGN2RFpix;
    
    YLEDRFOffs = mean(YLEDRFs(:,:,(find(OnOff < 1))),3);
    YLEDRFOns = mean(YLEDRFs(:,:,(find(OnOff > 0))),3);
    %NLEDRFOffs = mean(NLEDRFs(:,:,(find(OnOff < 1))),3);
    %NLEDRFOns = mean(NLEDRFs(:,:,(find(OnOff > 0))),3);
    
%     figure
% %     subplot(2,2,2), imagesc(NLEDRFOns)
% %     hold on
%      subplot(2,2,1), imagesc(YLEDRFOns)
%     title('mean Ons and Offs')
%     hold on
% %    subplot(2,2,4), imagesc(NLEDRFOffs)
%     hold on
%     subplot(2,2,3), imagesc(YLEDRFOffs)
%  
%     for z = 1:length(YLEDRFs(1,1,:))
%     figure
%     subplot(1,2,1), imagesc(YLEDRFs(:,:,z))
%     v1 = caxis;
%     title('independent scaling for each')
%     hold on
%     subplot(1,2,2), imagesc(YLEDRFs(:,:,z))
%     v2 = caxis;
%    % tempNLED(:,:,z) = (NLEDRFs(:,:,z) - min(v1)) / (max(v1) - min(v1));
%     tempYLED(:,:,z) = (YLEDRFs(:,:,z) - min(v2)) / (max(v1) - min(v1));
% %     if OnOff(z) < 1
% %         tempNLED(:,:,z) = 1-tempNLED(:,:,z);
% %         tempYLED(:,:,z) = 1-tempYLED(:,:,z);
% %     end
%     
%     figure
%     %subplot(1,2,1), imagesc(tempNLED(:,:,z))
%     %v3 = caxis;
%     title('scaled to axis of NLED')
%     hold on
%     subplot(1,2,2), imagesc(tempYLED(:,:,z))
% %     caxis(v3)
%     end
    
%     figure
%     subplot(1,2,1), imagesc(smooth(mean(tempNLED,3)),5)
%     title('smoothed version of scaled to axis of NLED')
%     hold on
%     subplot(1,2,2), imagesc(smooth(mean(tempYLED,3)),5)
 
% Use this paragraph when averaging across multiple neurons!!
%     mnNLED = mean(mean(mean(tempNLED)));
%     stdNLED = std(std(std(tempNLED)));
%     mnYLED = mean(mean(mean(tempYLED)));
%     stdYLED = std(std(std(tempYLED)));
  
% Use this paragraph when averaging within a single neuron
%     mnNLED = mean(mean(tempNLED));
%     stdNLED = std(std(tempNLED));
%     mnYLED = mean(mean(tempYLED));
%     stdYLED = std(std(tempYLED));
%     
%     if OnOff(q) == 0
% %         hicutNLED = mnNLED - (2*stdNLED);
% %         hiNLED = length(find(mean(tempNLED,3) < hicutNLED));
% %         hicutYLED = mnYLED - (2*stdYLED);
%         hiYLED = length(find(mean(tempYLED,3) < hicutYLED));
%     elseif OnOff(q) == 1
% %         hicutNLED = mnNLED + (2*stdNLED);
% %         hiNLED = length(find(mean(tempNLED,3) > hicutNLED));
% %         hicutYLED = mnYLED + (2*stdYLED);
%         hiYLED = length(find(mean(tempYLED,3) > hicutYLED));
%     end
end
%     [X,Y] = meshgrid(-9:9);
%     figure
%     subplot(1,2,1), surf(X,Y,mean(tempNLED,3))
%     hold on
%     subplot(1,2,2), surf(X,Y,mean(tempYLED,3))
%     
%     [Xq,Yq] = meshgrid(-9:0.5:9);
%     VNLED = interp2(X,Y,mean(tempNLED,3),Xq,Yq);
%     VYLED = interp2(X,Y,mean(tempYLED,3),Xq,Yq);
%     figure
%     subplot(1,2,2), surf(Xq,Yq,VYLED)
%     v4 = caxis;
%     hold on
%     subplot(1,2,1), surf(Xq,Yq,VNLED)
%    caxis(v4)
