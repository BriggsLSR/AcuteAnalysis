%mseq and impulse response calculation for good units

name = 'Enter number mseq cells';
prompt = {'number of cells'};
numlines = 1;
defaultparams = {'1'};
params = inputdlg(prompt,name,numlines,defaultparams);
numcells = str2num(params{1});


for q = 1:numcells
    RF = []; hipix = []; hival = []; lopix = []; loval = []; hiRF = []; loRF = [];
    
    [datafile,path] = uigetfile('C:\Users\Farran Briggs\Documents\MATLAB\workspaces\');
    load(datafile);
    
    name2 = 'Enter Recording sessions and unit';
    prompt2 = {'Unit','A=1,B=2'};
    numlines = 1;
    defaultparams2 = {'1','1'};
    params2 = inputdlg(prompt2,name2,numlines,defaultparams2);
 for  r = 1:2;
    unit = str2num(params2{1});
    AorB = str2num(params2{2});
    
    FPT = str2double(data(r).results{4,2}) / 10;
    
    switch AorB
        case 1
            kA = data(r).kernelAs(:,:,unit);
        case 2
            kA = data(r).kernelBs(:,:,unit);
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

 name3 = 'Enter peak frame and ON or OFF';
    prompt3 = {'Peak frame','ON(1) or OFF(0)'};
    defaultparams3 = {'3','1'};
    params3 = inputdlg(prompt3,name3,numlines,defaultparams3);
    peakFrame = str2num(params3{1});
    OnOff(q) = str2double(params3{2});
    
scrsz = get(groot,'ScreenSize');
figure('OuterPosition',[1 scrsz(4)/3 scrsz(3)/1.25 scrsz(4)/3])
switch peakFrame
    case 1
        subplot(1,5,1)
imagesc(KernelS.Mseq3)
v = caxis;
hold on
subplot(1,5,2), imagesc(KernelS.Mseq2)
caxis(v);
hold on
subplot(1,5,3), imagesc(KernelS.Mseq1)
caxis(v);
hold on
subplot(1,5,4), imagesc(KernelS.Mseq0)
caxis(v);
hold on
    case 2
        subplot(1,5,2)
imagesc(KernelS.Mseq2)
    v = caxis;
hold on
subplot(1,5,1), imagesc(KernelS.Mseq3)
caxis(v);
hold on
subplot(1,5,3), imagesc(KernelS.Mseq1)
caxis(v);
hold on
subplot(1,5,4), imagesc(KernelS.Mseq0)
caxis(v);
hold on
    case 3
       subplot(1,5,3)
imagesc(KernelS.Mseq1)
 v = caxis;
hold on 
subplot(1,5,1), imagesc(KernelS.Mseq3)
caxis(v);
hold on
subplot(1,5,2), imagesc(KernelS.Mseq2)
caxis(v);
hold on
subplot(1,5,4), imagesc(KernelS.Mseq0)
caxis(v);
hold on
    case 4
        subplot(1,5,4)
imagesc(KernelS.Mseq0)
v = caxis;
hold on
subplot(1,5,1), imagesc(KernelS.Mseq3)
caxis(v);
hold on
subplot(1,5,2), imagesc(KernelS.Mseq2)
caxis(v);
hold on
subplot(1,5,3), imagesc(KernelS.Mseq1)
caxis(v);
hold on
end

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
            
            if min(Cntrpix) < 16
                dist1 = min(Cntrpix);
                dist2 = max(Cntrpix);
                dist = min([dist1 dist2]);
                adval = dist - 1;
            elseif max(Cntrpix) > 44
                dist1 = 61 - min(Cntrpix);
                dist2 = 61 - max(Cntrpix);
                dist = min([dist1 dist2]);
                adval = dist - 1;
            else adval = 15;
            end
            if adval >= 7
            RFpixY = (Cntrpix(1)-adval:1:Cntrpix(1)+adval);
            RFpixX = (Cntrpix(2)-adval:1:Cntrpix(2)+adval);
            elseif adval < 7 && Cntrpix(1) < 16
                RFpixY = (1:1:7);
                RFpixX = (Cntrpix(2)-7:1:Cntrpix(2)+7);
            elseif adval < 7 && Cntrpix(1) > 44
                RFpixY = (55:1:61);
                RFpixX = (Cntrpix(2)-7:1:Cntrpix(2)+7);
            elseif adval < 7 && Cntrpix(2) < 16
            RFpixY = (Cntrpix(1)-7:1:Cntrpix(1)+7);
            RFpixX = (1:1:7);
            elseif adval < 7 && Cntrpix(2) > 44
            RFpixY = (Cntrpix(1)-7:1:Cntrpix(1)+7);
            RFpixX = (55:1:61);
            end
            RF = KernelS.Mseq3(RFpixX,RFpixY);
            backgrnd = mean(mean(KernelS.Mseq3));
            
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
            
             if min(Cntrpix) < 16
                dist1 = min(Cntrpix);
                dist2 = max(Cntrpix);
                dist = min([dist1 dist2]);
                adval = dist - 1;
            elseif max(Cntrpix) > 44
                dist1 = 61 - min(Cntrpix);
                dist2 = 61 - max(Cntrpix);
                dist = min([dist1 dist2]);
                adval = dist - 1;
            else adval = 15;
            end
            if adval >= 7
            RFpixY = (Cntrpix(1)-adval:1:Cntrpix(1)+adval);
            RFpixX = (Cntrpix(2)-adval:1:Cntrpix(2)+adval);
            elseif adval < 7 && Cntrpix(1) < 16
                RFpixY = (1:1:7);
                RFpixX = (Cntrpix(2)-7:1:Cntrpix(2)+7);
            elseif adval < 7 && Cntrpix(1) > 44
                RFpixY = (55:1:61);
                RFpixX = (Cntrpix(2)-7:1:Cntrpix(2)+7);
            elseif adval < 7 && Cntrpix(2) < 16
            RFpixY = (Cntrpix(1)-7:1:Cntrpix(1)+7);
            RFpixX = (1:1:7);
            elseif adval < 7 && Cntrpix(2) > 44
            RFpixY = (Cntrpix(1)-7:1:Cntrpix(1)+7);
            RFpixX = (55:1:61);
            end
            RF = KernelS.Mseq2(RFpixX,RFpixY);
            backgrnd = mean(mean(KernelS.Mseq2));
            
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
            
            if min(Cntrpix) < 16
                dist1 = min(Cntrpix);
                dist2 = max(Cntrpix);
                dist = min([dist1 dist2]);
                adval = dist - 1;
            elseif max(Cntrpix) > 44
                dist1 = 61 - min(Cntrpix);
                dist2 = 61 - max(Cntrpix);
                dist = min([dist1 dist2]);
                adval = dist - 1;
            else adval = 15;
            end
            if adval >= 7
            RFpixY = (Cntrpix(1)-adval:1:Cntrpix(1)+adval);
            RFpixX = (Cntrpix(2)-adval:1:Cntrpix(2)+adval);
            elseif adval < 7 && Cntrpix(1) < 16
                RFpixY = (1:1:7);
                RFpixX = (Cntrpix(2)-7:1:Cntrpix(2)+7);
            elseif adval < 7 && Cntrpix(1) > 44
                RFpixY = (55:1:61);
                RFpixX = (Cntrpix(2)-7:1:Cntrpix(2)+7);
            elseif adval < 7 && Cntrpix(2) < 16
            RFpixY = (Cntrpix(1)-7:1:Cntrpix(1)+7);
            RFpixX = (1:1:7);
            elseif adval < 7 && Cntrpix(2) > 44
            RFpixY = (Cntrpix(1)-7:1:Cntrpix(1)+7);
            RFpixX = (55:1:61);
            end
            RF = KernelS.Mseq1(RFpixX,RFpixY);
            backgrnd = mean(mean(KernelS.Mseq1));
            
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
            
            if min(Cntrpix) < 16
                dist1 = min(Cntrpix);
                dist2 = max(Cntrpix);
                dist = min([dist1 dist2]);
                adval = dist - 1;
            elseif max(Cntrpix) > 44
                dist1 = 61 - min(Cntrpix);
                dist2 = 61 - max(Cntrpix);
                dist = min([dist1 dist2]);
                adval = dist - 1;
            else adval = 15;
            end
            if adval >= 7
            RFpixY = (Cntrpix(1)-adval:1:Cntrpix(1)+adval);
            RFpixX = (Cntrpix(2)-adval:1:Cntrpix(2)+adval);
            elseif adval < 7 && Cntrpix(1) < 16
                RFpixY = (1:1:7);
                RFpixX = (Cntrpix(2)-7:1:Cntrpix(2)+7);
            elseif adval < 7 && Cntrpix(1) > 44
                RFpixY = (55:1:61);
                RFpixX = (Cntrpix(2)-7:1:Cntrpix(2)+7);
            elseif adval < 7 && Cntrpix(2) < 16
            RFpixY = (Cntrpix(1)-7:1:Cntrpix(1)+7);
            RFpixX = (1:1:7);
            elseif adval < 7 && Cntrpix(2) > 44
            RFpixY = (Cntrpix(1)-7:1:Cntrpix(1)+7);
            RFpixX = (55:1:61);
            end
            RF = KernelS.Mseq0(RFpixX,RFpixY);
            backgrnd = mean(mean(KernelS.Mseq0));
    end
    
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
    
    logRF = zeros(size(RF));
    logRF(hipix) = 1;
    RFlog = bwareaopen(logRF,10);
    
    figure
    subplot(1,2,1), imagesc(hiRF)
    hold on
    subplot(1,2,2), imagesc(RFlog)
       
    RFsize(q,1,r) = length(nonzeros(RFlog));
    RFsize(q,2,r) = mean(hival) - backgrnd;

 end
end
   RFsize
  
% Use this paragraph when averaging within a single neuron

%     mnYLED = mean(mean(tempYLED));
%     stdYLED = std(std(tempYLED));
%     
%     if OnOff(q) == 0
%         hicutNLED = mnNLED - (2*stdNLED);
%         hiNLED = length(find(mean(tempNLED,3) < hicutNLED));
%         hicutYLED = mnYLED - (2*stdYLED);
%         hiYLED = length(find(mean(tempYLED,3) < hicutYLED));
%     elseif OnOff(q) == 1
%         hicutNLED = mnNLED + (2*stdNLED);
%         hiNLED = length(find(mean(tempNLED,3) > hicutNLED));
%         hicutYLED = mnYLED + (2*stdYLED);
%         hiYLED = length(find(mean(tempYLED,3) > hicutYLED));
%     end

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
