%calculating population PSTH for latency illustration for Xs and Ys

name = 'Enter number of X or Y cells';
prompt = {'number of cells'};
numlines = 1;
defaultparams = {'23'};
params = inputdlg(prompt,name,numlines,defaultparams);
numcells = str2num(params{1});

for j = 1:numcells

[datafile,path] = uigetfile('C:\Users\Farran Briggs\Documents\MATLAB\workspaces\');
load(datafile);

name2 = 'Enter Recording sessions and unit';
prompt2 = {'Recording Session (w/led first)','Unit','A=1,B=2'};
numlines = 1;
defaultparams2 = {'[1 2]','1','1'};
params2 = inputdlg(prompt2,name2,numlines,defaultparams2);
r = str2num(params2{1});
unit = str2num(params2{2});
AorB = str2num(params2{3});

    grattsL = []; grattsN = []; psthL = []; psthN = [];
    
    numtrialsL = length(data(r(1)).trialstartts);
    for q = 1:numtrialsL
        z = [];
        z = find(data(r(1)).gratcyclets > data(r(1)).trialstartts(q));
        grattsL(q) = data(r(1)).gratcyclets(z(1));
    end
    
    numtrialsN = length(data(r(2)).trialstartts);
    for q = 1:numtrialsN
        z = [];
        z = find(data(r(2)).gratcyclets > data(r(2)).trialstartts(q));
        grattsN(q) = data(r(2)).gratcyclets(z(1));
    end
    
    switch AorB
        case 1
            [psthL trialspx] = mpsth(data(r(1)).unitAts(:,unit),grattsL,'pre',0,'post',200,'binsz',5,'chart',0);
            [psthN trialspx] = mpsth(data(r(2)).unitAts(:,unit),grattsN,'pre',0,'post',200,'binsz',5,'chart',0);
        case 2
            [psthL trialspx] = mpsth(data(r(1)).unitBts(:,unit),grattsL,'pre',0,'post',200,'binsz',5,'chart',0);
            [psthN trialspx] = mpsth(data(r(2)).unitBts(:,unit),grattsN,'pre',0,'post',200,'binsz',5,'chart',0);
    end
  
   popPSTHLED(j,:) = psthL(:,2);
   popPSTHNoLED(j,:) = psthN(:,2);
   
end

