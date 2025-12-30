numlines = 1;
name = 'Enter info for cell to analyze';
prompt = {'units','AorBorC (1,2,3)'};
defaultparams = {'[2 3 5 5 5]','[1 1 1 2 3]'};
params = inputdlg(prompt,name,numlines,defaultparams);
units = str2num(params{1});
ABC = str2num(params{2});
CVs = [];

for r = 1:length(units)
    switch ABC(r)
        case 1
            unit = units(r);
        case 2
            unit = units(r) + 32;
        case 3
            unit = units(r) + 64;
    end
    spont=[]; ori=[]; output=[];
    spont = mean([mean(OriNLED.spont(:,unit)) mean(SFNLED.spont(:,unit)) mean(TFNLED.spont(:,unit))]);
    ori = OriNLED.sum(:,unit) - spont;
    ori(11) = ori(1);
    output = cirvar(ori);
    CVs = cat(1,CVs,output(2)); 
end