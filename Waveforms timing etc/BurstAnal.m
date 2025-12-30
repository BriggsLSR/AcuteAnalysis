
name1 = 'Enter Number of cells to analyze (<=6)';
prompt1 = {'Number of cells'};
numlines = 1;
defaultparams1 = {'1'};
params1 = inputdlg(prompt1,name1,numlines,defaultparams1);
numRep = str2double(params1{1});

for i = 1:numRep
    [datafile,path] = uigetfile('C:\Users\Farran Briggs\Documents\MATLAB\workspaces\');
    load(datafile);
    
    name = 'Enter infor for cell to analyze';
    prompt = {'unit','AorB (1 or 2)','mseqfilew/NoLED','mseqfilew/LED'};
    defaultparams = {'1','1','1','0'};
    params = inputdlg(prompt,name,numlines,defaultparams);
    unit = str2double(params{1});
    AorB = str2double(params{2});
    r1 = str2double(params{3});
    r2 = str2double(params{4});
    
    if AorB == 1
        spikes1 = data(r1).unitAts(:,unit);
        if r2 ~=0
            spikes2 = data(r2).unitAts(:,unit);
        end
    elseif AorB == 2
        spikes1 = data(r1).unitBts(:,unit);
        if r2 ~=0
            spikes2 = data(r2).unitAts(:,unit);
        end
    end
    
    spikes1(find(spikes1 == 0)) = [];
    numspikes1 = length(spikes1);
    if r2 ~=0
        spikes2(find(spikes2 == 0)) = [];
        numspikes2 = length(spikes2);
    end
    
    burstcount1 = 0;
    burstcount2 = 0;
    for x = 2:(numspikes1-1)
        if spikes1(x+1) - spikes1(x) <= 0.002 && spikes1(x) - spikes1(x-1) >= 0.1
            burstcount1 = burstcount1 + 2;
        end
    end
    
    if r2 ~=0
        for x = 2:(numspikes2-1)
            if spikes2(x+1) - spikes2(x) <= 0.002 && spikes2(x) - spikes2(x-1) >= 0.1
                burstcount2 = burstcount2 + 2;
            end
        end
    end
    
    burstnoLED(i,1) = burstcount1;
    burstnoLED(i,2) = burstcount1 / numspikes1 * 100;
    if r2 ~=0
        withLED(i,1) = burstcount2;
        withLED(i,2) = burstcount2 / numspikes2 * 100;
    end
    
    if AorB == 1
        ISIs(r1,:) = data(r1).ISIAdist(unit,:);
    elseif AorB == 2
        ISIs(r1,:) = data(r1).ISIBdist(unit,:);
    end
    sumISI = sum(ISIs,1);
    subplot(3,2,i)
    bar(sumISI(1:150))
    hold on
    perbin1 = sumISI(1) / sum(sumISI) * 100;
    [maxcount,maxbin] = max(sumISI);
    
    ISIoutput(i,:) = [perbin1 maxbin maxcount];
    
    clear spikes1 spikes2 AorB r1 r2 data channels filelist GoodUnits unit ISIs
end