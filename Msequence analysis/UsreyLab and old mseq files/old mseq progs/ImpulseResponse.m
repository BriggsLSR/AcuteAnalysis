function ImpulseResponse(NewKernel);
for i = 1:size(NewKernel.Raw,3)
    temp_kernel =reshape(NewKernel.Raw(:,:,i),16*16,1);
NewKernel.OnImpulseResponse(i) = (sum(temp_kernel(NewKernel.CurrentListOn)))/(32767*.0071*4);
    NewKernel.OffImpulseResponse(i) = (sum(temp_kernel(NewKernel.CurrentListOff)))/(32767*.0071*4);
end

figure(1),plot(NewKernel.OnImpulseResponse,'r')
hold on
figure(1),plot(NewKernel.OffImpulseResponse,'b')
hold off