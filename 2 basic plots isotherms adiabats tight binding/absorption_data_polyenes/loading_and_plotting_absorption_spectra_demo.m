% Demo script for loading and plotting data from a file: absorption spectra
%
% In this demo we will load and plot some absorption spectroscopy data,
% recorded for several cyanine dyes in methanol using a Cary 5000
% spectrometer.

%% load data manually
% The simplest way to load the data is to use the "Import Data" wizard and
% tell it to use "numeric matrix". You can adjust the data range if
% necessary. It will create a matrix of data with the same name as the file
% (if the filename is acceptable as a Matlab variable name). 
% 
% Do that before running this cell. Then we can separate the pieces:

data=Chem542L_polyenes_example_Cary5000;
wavelength=data(:,1);
baseline=data(:,2);
dye_1=data(:,4);
dye_2=data(:,6);
dye_3=data(:,8);

%% make a plot
plot(wavelength,[baseline dye_1 dye_2 dye_3]);
xlabel('Wavelength / nm')
ylabel('Absorbance / AU')
title('Absorption spectra of some cyanine dyes')

%% Adjust the limits and add a legend
xlim([400 800])
ylim([-0.1 2])
legend('methanol baseline','cyanine 1','cyanine 2','cyanine 3')

% set the legend location
legend('methanol baseline','cyanine 1','cyanine 2','cyanine 3','Location','northwest')

%% make a plot of the normalized absorbance
% subtract baseline (usually we have the spectrometer do this, but
% sometimes you have a bad baseline correction or need to do it manually)
dye_1c=dye_1-baseline;
dye_2c=dye_2-baseline;
dye_3c=dye_3-baseline;

% Now to divide each by the maximum
plot(wavelength,[dye_1c/max(dye_1c) dye_2c/max(dye_2c) dye_3c/max(dye_3c)])
xlabel('Wavelength / nm')
ylabel('Normalized absorbance')
title('Normalized absorption of some cyanine dyes')
xlim([400 800])
ylim([-0.1 1.5])

% here I will save a "handle" (object) for the legend
mylegend=legend('cyanine 1','cyanine 2','cyanine 3');
% now you can set properties for the legend using its methods:
mylegend.Location = 'northwest';
mylegend.Box = 'off'
%% Another way to load the data
% You can try to automate loading of data from files, but it can be tricky
% to get right. You can also get the ImportData wizard to save a script
% that does what you had it do, and then copy out the key parts.
dataFile = 'Chem542L_polyenes_example_Cary5000.csv';
% readmatrix is a simple built-in to do this sort of thing
spectraData = readmatrix(dataFile);
% here it didn't track the headers correctly, and so the data needed to be
% trimmed. You can inspect the matrix in the workspace after loading it to
% see what it did: two rows of NaN's (not a number) at the top
data=spectraData(3:603,:);
