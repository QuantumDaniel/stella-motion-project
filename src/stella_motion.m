spectra = str2num(fileread('data/stella.txt'));
starnames = [
    "HD  30584"
    "HD  10032"
    "HD  64191"
    "HD   5211"
    "HD  56030"
    "HD  94028"
    "SAO102986"
    ];

nObs = size(spectra,1);
lambdaStart = 630.02;
lambdaDelta = 0.14;

lambdaEnd = lambdaStart + (nObs-1)*lambdaDelta;
lambda = (lambdaStart:lambdaDelta:lambdaEnd);
s = spectra(:,6);
%Plotting the spectra graph

plot(lambda,s,'.-');
xlabel('Wavelength');
ylabel('Intensity');

%getting the minimum value of s an its index
[sHa,idx] = min(spectra);
lambdaHa = lambda(idx);

%adding a marker
hold on
plot(lambdaHa,sHa,'rs', MarkerSize=8);
hold off

%calculating the red shift factor and speed
z = (lambdaHa/656.28)-1;
speed = z*299792.458;

%loop to generate for number of stars

for v = 1:7
    s = spectra(:,v);

    if speed(v) <= 0
        plot(lambda,s,"--")
        hold on
    elseif speed(v)>0
        plot(lambda,s,LineWidth=3)


    end

end
hold off
legend(starnames)

% movaway = starnames(speed>0);