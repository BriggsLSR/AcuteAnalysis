%this opens up the ConSF data structure for (made with CreateDataStructure) and analyzes ConSF tuning data which are then saved to the
%'data' structure within each session variable.


[datafile,path] = uigetfile('Z:\Data\Student Temp Folder\Tanique\Tuning Data\');  %opens GUI which allows you to choose which datafile to analyze
load(datafile);
edge = (0:0.001:2);

for r = 1:length(data) %cycles through each file in 'data'. Each file is from a session where one tuning parameter was varied, both without LED and with LED
    smTunA = []; smTunB = []; smTunC = []; histAs = []; histBs = []; histCs = []; % clears these variables each loop
    itt = str2num(char(data(r).results1(3,2))); %defines intertrial time
    gratdur = str2num(char(data(r).results1(2,2))); % duration of grating presentation on single trial
    numrepeats = round(str2num(char(data(r).results1(1,2)))); %number of repeats within each session (i.e. did we step through the tuning 2 or 3 times)
    tf = str2num(char(data(r).results2(4,2))); %temporal frequency of grating. Specified during recording

    if isempty(data(r).gratcyclets) ~=1
        numtrials = length(data(r).trialstartts); %defines number of trials as the length of the trial start time stamp matrix found in the data structure
        trialgth = round(numtrials/numrepeats); % length of a given trial

        gratts=[];
        for q = 1:numtrials
            z = [];
            z = find(data(r).gratcyclets > data(r).trialstartts(q)); %finds grating cycle times that occured during a trial
            gratts(q) = data(r).gratcyclets(z(1));
        end
    elseif isempty(data(r).gratcyclets) == 1 && isempty(data(r).trialendts) ~= 1
        numtrials = length(data(r).trialendts);
        trialgth = round(numtrials/numrepeats);
        gratts = data(r).trialendts - 2;
    end

    if length(data(r).unitAts(:,1)) > 1 % If there are Unit A spike times...
        for x = 1:numtrials %find spike times that occured during the trial and while the grating was present
            for y = 1:length(data(r).unitAts(1,:))
                histtempA = []; sponttempA = []; aA = []; uA = [];
                aA = find(data(r).unitAts(:,y) > gratts(x) & data(r).unitAts(:,y) < data(r).trialendts(x));
                uA = data(r).unitAts(aA,y);
                uA = uA - gratts(x);
                smTunA(x,y) = length(uA);
                if smTunA(x,y) > 0
                    smTunA(x,y) = length(uA) / gratdur;
                    histtempA = histc(uA, edge);
                else
                    smTunA(x,y) = length(uA);
                    histtempA = zeros(1,length(edge));
                end
                sponttempA = find(data(r).unitAts(:,y) > (data(r).trialendts(x) - (2*itt)) & data(r).unitAts(:,y) < (data(r).trialendts(x) - itt));
                spontA(x,y) = length(sponttempA) / itt;
                histAs(y,:,x) = histtempA;
            end
        end
        tempAsm=[]; tempAsp=[];
        for a = 1:numrepeats
            tempAsm(:,:,a) = smTunA(((a-1)*trialgth + 1):(trialgth*a),:);
            tempAsp(:,:,a) = spontA(((a-1)*trialgth + 1):(trialgth*a),:);
        end
        smTunA = mean(tempAsm,3);
        spontA = mean(tempAsp,3);
        SterrspkA = std(tempAsm,0,3)./sqrt(numrepeats);
        histAs = sum(histAs,3);
        data(r).spont = spontA;
        data(r).sumConSF = smTunA;
        data(r).Hist = histAs;
        data(r).Sterr = SterrspkA;
    else
        data(r).spont = [0 0];
        data(r).sumConSF = [0 0];
        data(r).Hist = [0 0];
        data(r).Sterr = [0 0];
    end

    if length(data(r).unitBts(:,1)) > 1 %same as previous loop, only for Unit Bs
        for x = 1:numtrials
            for y = 1:length(data(r).unitBts(1,:))
                histtempB = []; sponttempB = []; aB = []; uB = [];
                aB = find(data(r).unitBts(:,y) > gratts(x) & data(r).unitBts(:,y) < data(r).trialendts(x));
                uB = data(r).unitBts(aB,y);
                uB = uB - gratts(x);
                smTunB(x,y) = length(uB);
                if smTunB(x,y) > 0
                    smTunB(x,y) = length(uB) / gratdur;
                    histtempB = histc(uB, edge);
                else
                    smTunB(x,y) = length(uB);
                    histtempB = zeros(1,length(edge));
                end
                sponttempB = find(data(r).unitBts(:,y) > (data(r).trialendts(x) - (2*itt)) & data(r).unitBts(:,y) < (data(r).trialendts(x) - itt));
                spontB(x,y) = length(sponttempB) / itt;
                histBs(y,:,x) = histtempB;
            end
        end
        tempBsm=[]; tempBsp=[];
        for a = 1:numrepeats
            tempBsm(:,:,a) = smTunB(((a-1)*trialgth + 1):(trialgth*a),:);
            tempBsp(:,:,a) = spontB(((a-1)*trialgth + 1):(trialgth*a),:);
        end
        smTunB = mean(tempBsm,3);
        spontB = mean(tempBsp,3);
        SterrspkB = std(tempBsm,0,3)./sqrt(numrepeats);
        histBs = sum(histBs,3);
        data(r).spont = cat(2,data(r).spont,spontB);
        data(r).sumConSF = cat(2,data(r).sumConSF,smTunB);
        data(r).Hist = cat(1,data(r).Hist,histBs);
        data(r).Sterr = cat(2,data(r).Sterr,SterrspkB);
    end

    if length(data(r).unitCts(:,1)) > 1 % Same as previous loops, only for Unit Cs
        for x = 1:numtrials
            for y = 1:length(data(r).unitCts(1,:))
                histtempC = []; sponttempC = []; aC = []; uC = [];
                aC = find(data(r).unitCts(:,y) > gratts(x) & data(r).unitCts(:,y) < data(r).trialendts(x));
                uC = data(r).unitCts(aC,y);
                uC = uC - gratts(x);
                smTunC(x,y) = length(uC);
                if smTunC(x,y) > 0
                    smTunC(x,y) = length(uC) / gratdur;
                    histtempC = histc(uC, edge);
                else
                    smTunC(x,y) = length(uC);
                    histtempC = zeros(1,length(edge));
                end
                sponttempC = find(data(r).unitCts(:,y) > (data(r).trialstartts(x) - (2*itt)) & data(r).unitCts(:,y) < (data(r).trialstartts(x) - itt));
                spontC(x,y) = length(sponttempC) / itt;
                histCs(y,:,x) = histtempC;
            end
        end
        tempCsm=[]; tempCsp=[];
        for a = 1:numrepeats
            tempCsm(:,:,a) = smTunC(((a-1)*trialgth + 1):(trialgth*a),:);
            tempCsp(:,:,a) = spontC(((a-1)*trialgth + 1):(trialgth*a),:);
        end
        smTunC = mean(tempCsm,3);
        spontC = mean(tempCsp,3);
        SterrspkC = std(tempCsm,0,3)./sqrt(numrepeats);
        histCs = sum(histCs,3);
        data(r).sumConSF = cat(2,data(r).sumConSF,smTunC);
        data(r).spont = cat(2,data(r).spont,spontC);
        data(r).Hist = cat(1,data(r).Hist,histCs);
        data(r).Sterr = cat(2,data(r).Sterr,SterrspkC);
    end
    save([path datafile],'data','filelist','channels','-mat')
    clear Results Results2 a aA aB aC histAs histBs histCs histtempA histtempB histtempC smTunA smTunB smTunC spontA spontB spontC sponttempA sponttempB sponttempC SterrspkA SterrSpkB SterrSpkC tempAsm tempAsp tempBsm tempBsp tempCsm tempCsp tf uA uB uC x y

    %now plot the data you generated
    conSFmat = data(r).units;
    for x = 1:length(data(r).sumConSF(1,:))
        if sum(data(r).sumConSF(1:5,x)) > 0
            conSFmat(3,:) = data(r).sumConSF(:,x);
            plotmat(5,:) = conSFmat(3,21:25);
            plotmat(4,:) = conSFmat(3,16:20);
            plotmat(3,:) = conSFmat(3,11:15);
            plotmat(2,:) = conSFmat(3,6:10);
            plotmat(1,:) = conSFmat(3,1:5);

            Xunits = conSFmat(2,1:5);
            Yunits = conSFmat(1,[1 6 11 16 21]);
            figure
            imagesc(Xunits,Yunits,interp2(plotmat))
            colorbar
        end
    end
end





