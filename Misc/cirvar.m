function [output] = cirvar(values)

angles = (0:36:360);
values = values / max(values);
rads = angles * pi / 180;
d = 36 * pi / 180;

if length(rads) > length(values)
    rads(end) = [];
end

for k = 1:length(rads)
    theta(k) = values(k) * exp(1i*rads(k));
end

rbar = mean(theta);
output(1) = rad2deg(angle(rbar));

R = (d / (2*sin(d/2))) * abs(rbar);

output(2) = 1 - R;

output(3) = sqrt(2 * (1 - R));

figure
polar(angle(theta),abs(theta),'k')
hold on
compass(angle(rbar),abs(rbar),'g')