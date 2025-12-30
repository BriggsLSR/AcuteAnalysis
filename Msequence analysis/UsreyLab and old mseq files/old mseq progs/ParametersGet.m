function Parameters = ParametersGet(ParFile,IV);
stop=0;
i=0;
P=zeros(1,100);
ParFile;
Parameters=[];
fid=fopen(ParFile);
if fid==-1
    error(['Par file does not exist("' ParFile '")'])
end
while stop==0
    i=i+1;
    [temp1 temp2] =textread(ParFile,'%s%s',1,'headerlines',2+i,'whitespace','"');
    
    temp1=char(temp1);
    temp2=str2num(char(temp2));
    if size(temp2,2)==2
        temp2=temp2(2);
    end
    if strcmp(temp1,'Small Diameter ')==1
        Parameters.SmallDiameter =temp2;
    elseif strcmp(temp1,'Low Grating Contrast')==1
        Parameters.SmallDiameter =temp2;
    elseif strcmp(temp1,'Grating Diameter')==1
        Parameters.PeakDiameter =temp2;
    elseif strcmp(temp1,'Peak Diameter')==1
        Parameters.PeakDiameter =temp2;
    elseif strcmp(temp1,'High Grating Contrast')==1
        Parameters.LargeDiameter =temp2;
    elseif isempty(findstr(temp1,'Large Diameter'))==0
        Parameters.LargeDiameter =temp2;
    elseif strcmp(temp1,'Peak Spatial Frequency')==1
        Parameters.PeakSF=temp2;
    elseif strcmp(temp1,'Low Spatial Frequency')==1
        Parameters.LowSF =temp2;
    elseif strcmp(temp1,'High Spatial Frequency')==1
        Parameters.HighSF =temp2;
    elseif isempty(findstr(temp1,'Cell Type'))==0
        Parameters.OnOff =temp2;
    elseif isempty(findstr(temp1,'Grating Orientation'))==0
        P(1)=P(1)+1;
        Parameters.Orientation(P(1)) =temp2;
        if IV==1
            Parameters.IndependentVariable(P(1))=temp2;
        end
    elseif isempty(findstr(temp1,'Grating Contrast'))==0
        P(4)=P(4)+1;
        Parameters.Contrast(P(4)) =temp2;
        if IV==4
            Parameters.IndependentVariable(P(4))=temp2;
        end
    elseif isempty(findstr(temp1,'Aperture Width'))==0
        P(5)=P(5)+1;
        Parameters.Diameter(P(5))=temp2;
        if IV==5
            Parameters.IndependentVariable(P(5))=temp2;
        end
    elseif isempty(findstr(temp1,'Temporal Frequency'))==0
        P(3)=P(3)+1;
        Parameters.TemporalFrequency(P(3)) =temp2; 
        if IV==3
            Parameters.IndependentVariable(P(3))=temp2;
        end
    elseif isempty(findstr(temp1,'Spatial Frequency'))==0
        P(2)=P(2)+1;
        Parameters.SpatialFrequency(P(2)) =temp2;
        if IV==2
            Parameters.IndependentVariable(P(2))=temp2;
        end
    end
    if isempty(temp1)
        stop=1;
    end
end
