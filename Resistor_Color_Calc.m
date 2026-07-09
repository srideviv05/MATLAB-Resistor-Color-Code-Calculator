clc; %Clears the Command Window, not the Workspace.
clear; %Removes everything from Workspace.

while true

%Option Menu
fprintf('\n\n==================================\n');
fprintf('RESISTOR COLOR CODE CALCULATOR\n');
fprintf('==================================\n');

fprintf('1. Color to Resistance\n');
fprintf('2. Resistance to Color\n');

choice = input('\nEnter your choice: ');

%OPTION 1
if choice == 1
    fprintf('\nColor to Resistance Calculator\n');

% Color Codes
colors = {'black','brown','red','orange','yellow','green','blue','violet','grey','white'};
tol_colors = {'brown','red','gold','silver'};
tol_values = {'1%','2%','5%','10%'};
disp('Available Colors: ');
fprintf('%s ', colors{:});
fprintf('\nAvailable Colors for Tolerance: \n');
fprintf('%s ',tol_colors{:});

%Input Band Values
band1 = lower(input('\nEnter the First Band: ','s'));
band2 = lower(input('Enter the Second Band: ','s'));
band3 = lower(input('Enter the Third Band: ','s'));
band4 = lower(input('Enter the Tolerance Band: ','s'));

%Find Corresponding Values
d1 = find(strcmp(colors,band1)) - 1; %-1 because MATLAB indexing starts from 1, but Resistors indexs start from 0. 
d2 = find(strcmp(colors,band2)) - 1;
mult = find(strcmp(colors,band3)) - 1;
tolerance = find(strcmp(tol_colors,band4));

% Check Validity
if isempty(d1) || isempty(d2) || isempty(mult) ||isempty(tolerance)
    disp('Invalid color entered!');
   continue;
end

% Calculate Resistance
resistance = (d1*10 + d2) * 10^mult;

% Get Tolerance
tol = tol_values{tolerance};

%Tolerance Range
tol_num = str2double(erase(tol,'%'));

min_res = resistance*(1 - tol_num/100);
max_res = resistance*(1 + tol_num/100);

%Convert Units 
if resistance >= 1e6
    value = resistance/1e6;
    unit = 'MOhm';
elseif resistance >= 1e3
    value = resistance/1e3;
    unit = 'kOhm';
else
    value = resistance;
    unit = 'Ohm';
end

if resistance >= 1e6
    min_res = min_res/1e6;
    max_res = max_res/1e6;
    unit = 'MOhm';
elseif resistance >= 1e3
    min_res = min_res/1e3;
    max_res = max_res/1e3;
    unit = 'kOhm';
end

% Display Result
fprintf('\n----------------------------------\n');
fprintf('Selected Bands:\n');
fprintf('----------------------------------\n');
fprintf('Band 1      : %s\n', band1);
fprintf('Band 2      : %s\n', band2);
fprintf('Multiplier  : %s\n', band3);
fprintf('Tolerance   : %s\n', band4);
fprintf('----------------------------------\n');
fprintf('Resistance Value : %.2f %s\n', value, unit);
fprintf('Tolerance        : ±%s\n', tol);
fprintf('Minimum Range Value : %.2f %s\n', min_res, unit);
fprintf('Maximum Range Value : %.2f %s\n', max_res, unit);
fprintf('----------------------------------\n\n');

%Option 2
elseif choice == 2
fprintf('\nResistance to Color Calculator\n');

%Input From User
res_input = lower(input('Enter Resistance Value: ','s'));

if contains(res_input,'k')
    resistance = str2double(erase(res_input,'k')) * 1e3;

elseif contains(res_input,'m')
    resistance = str2double(erase(res_input,'m')) * 1e6;

else
    resistance = str2double(res_input);
end

if isnan(resistance) || resistance <= 0
    disp('Invalid resistance value.');
    continue;
end

%Tolerance Input From User
fprintf('\nTolerance Options:\n');
fprintf('1. Brown (1%%)\n');
fprintf('2. Red (2%%)\n');
fprintf('3. Gold (5%%)\n');
fprintf('4. Silver (10%%)\n');

tol_choice = input('Choose Tolerance: ');

if tol_choice == 1
    band4 = 'brown';
elseif tol_choice == 2
    band4 = 'red';
elseif tol_choice == 3
    band4 = 'gold';
elseif tol_choice == 4
    band4 = 'silver';
else
    disp('Invalid Choice!');
    continue;
end

colors = {'black','brown','red','orange','yellow',...
              'green','blue','violet','grey','white'};

%To Calculate the Bands
temp = resistance;
multiplier = 0;

while temp >= 100
    temp = temp/10;
    multiplier = multiplier + 1;
end

%Extracting the first two digits
first_digit = floor(temp/10);
second_digit = mod(round(temp),10);

%Convert Numbers to Colors
band1 = colors{first_digit + 1};
band2 = colors{second_digit + 1};
band3 = colors{multiplier + 1};

% Check if exact value exists
approx_res = (first_digit*10 + second_digit) * 10^multiplier;

if approx_res ~= resistance
    fprintf('\nNote: %.0f Ohm is not an exact 4-band resistor value.\n', resistance);
    error_percent = abs(approx_res - resistance)/resistance * 100;
fprintf('Closest value represented: %.0f Ohm\n', approx_res);
fprintf('Approximation Error      : %.2f %%\n', error_percent);
end

%Display 
fprintf('\n----------------------------------\n');
fprintf('Color Bands:\n');
fprintf('----------------------------------\n');
fprintf('Band 1 : %s\n', band1);
fprintf('Band 2 : %s\n', band2);
fprintf('Band 3 : %s\n', band3);
fprintf('Band 4 : %s\n', band4);
fprintf('----------------------------------\n\n');

%If User Input Anything Other Than 1 or 2 
else
  disp('Invalid Choice!');
end

%Ask if the user wants to do another Calculation 
again = input('\nDo another calculation? (y/n): ','s');
if strcmpi(again,'n')
    fprintf('\nThank you for using the Resistor Color Code Calculator!\n');
    break;
end

end