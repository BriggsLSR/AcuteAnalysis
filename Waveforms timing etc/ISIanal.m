[datafile,path] = uigetfile('C:\Users\fbriggs\Documents\Documents-Farransmacbook\MATLAB\matlabfiles\Doublet');
load(datafile);
numlines = 1;
name = 'Enter infor for cell to analyze';
prompt = {'unit','AorB (1 or 2)'};
defaultparams = {'4','1'};
params = inputdlg(prompt,name,numlines,defaultparams);
unit = str2double(params{1});
AorB = str2double(params{2});
ISIs = [];

for r = 1:length(data)
    if AorB == 1
        ISIs(r,:) = data(r).ISIAdist(unit,:);
    elseif AorB == 2
        ISIs(r,:) = data(r).ISIBdist(unit,:);
    end
end

sumISI = sum(ISIs,1);
bar(sumISI(1:150))

perbin1 = sumISI(1) / sum(sumISI) * 100;
[maxcount,maxbin] = max(sumISI);

output = [perbin1 maxbin maxcount];