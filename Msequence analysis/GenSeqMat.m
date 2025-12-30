%this script generates a variable 'Sequence' which is called in the
%Msequence program. This program uses the 'Mseq' character string which
%is one long m-sequence that was made in the Usrey lab. You will need to
% load the 'Mseq' variable before running this.  Make sure your
%parameters match those used in the Msequence program!!!!!

nX = 16;
nY = 16;
step = 2^15/(nX*nY);
pick = 0;

for j = 1:(length(Mseq)/2)
    i = [];
    for i = 1:(nX*nY)
        if j == 1 && i == 1
            pick = 1;
        else
            pick = pick + step;
        end
        if pick > 32767
            pick = pick - 32767;
        end
        if Mseq(pick) == '1'
            Sequence(j,i) = 1;
        elseif Mseq(pick) == '0'
            Sequence(j,i) = 0;
        end
    end
end



