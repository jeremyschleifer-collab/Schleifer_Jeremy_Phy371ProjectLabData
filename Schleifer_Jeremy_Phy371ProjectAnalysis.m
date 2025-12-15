%% Sphere Properties
asph = 0.0381/2; % Radius [m]
Vsph = (4/3) * pi * asph^3; % Volume [m^3]
Msph = 0.2273217; % Mass [kg]
rhomsph = 7849; % Density [Kg/m^3]
Ksph = 1.3259354e-5; % Thermal diffusivity [m^2/s]
kbsph = 46.6; % Thermal conductivity [W/m/K]
cmsph = 475; % specific heat capacity/mass [J/Kg/K]
Csph = cm*M; % Heat capacity
lambda1thSph = Ksph*(pi^2/asph^2/4);

L = 0.15;
Rrod = 0.005;
Krod = 9.71e-5;
x0 = 2.40483; % First zero of the Bessel 
x1 = 5.52008;
lambda1Rod = 0.5*x0^2*Krod/L^2;
%% Get data
TempData = readmatrix("C:\Users\jerem\OneDrive\Documents\Phy371ProjectV1Data.csv");
RodCoolingData=readmatrix("C:\Users\jerem\OneDrive\Documents\Phy371ProjectRodCoolingData.csv");
RodHeatingdata = readmatrix("C:\Users\jerem\OneDrive\Documents\Phy371ProjectRodHeatingData.csv");
SphHeatingData = readmatrix("C:\Users\jerem\OneDrive\Documents\Phy371ProjectSphHeatingData.csv");

%HeatingData = readmatrix("C:\Users\jerem\OneDrive\Documents\Phy371ProjectHeatingData.csv");
%HeatinData2 = readmatrix("C:\Users\jerem\OneDrive\Documents\Phy371ProjectHeatingData2.csv");
%% Organize data
Temp1 = TempData(1:2:end);
Time1 = TempData(2:2:end);

TempRodCool = RodCoolingData(2:2:end);
TimeRodCool = RodCoolingData(1:2:end);
TimeRodHeat = RodHeatingdata(1:2:end);
TempRodHeat = RodHeatingdata(2:2:end);
TempSphHeat = SphHeatingData(1:2:end);
TimeSphHeat = SphHeatingData(2:2:end);
%Temp3 = HeatingData2(2:2:end);
%Time3 = HeatingData2(1:2:end);

Vout1 = Temp1;
Vout1 = 5.*Vout1./1023;
R1 = 1000;
Vin = 5;
R21 = R1.*(Vin - Vout1)./Vout1;


VoutRodCool = 5.*TempRodCool./1023;
R2RodCool = R1.*(VoutRodCool./(Vin - VoutRodCool));
TimeRodCool = TimeRodCool- TimeRodCool(1);
VoutRodHeat = 5/1023.*TempRodHeat;
R2RodHeat = R1.*(VoutRodHeat./(Vin-VoutRodHeat));

VoutSphHeat = 5/1023.*TempSphHeat;
R2SphHeat = R1.*(VoutSphHeat./(Vin-VoutSphHeat));
%Vout3 = 5.*Temp3./1023;
%R23 = R1.*(Vin-Vout3)./Vout3;
Rref = 3300;
 
A1 = 3.35440163e-3;
B1 = 2.56984e-4;
C1 = 2.620131e-6;
D1 = 6.383097e-8;
ratioR21 = R21./Rref;

RatioRodCool = R2RodCool./Rref;
RatioRodHeat = R2RodHeat./Rref;
RatioSphHeat = R2SphHeat./Rref;
T1 =1./(A1 + B1.*log(ratioR21) + C1.*(log(ratioR21)).^2 + D1.*(log(ratioR21)).^3);

TRodCool = 1./(A1 + B1.*log(RatioRodCool) + C1.*(log(RatioRodCool)).^2 + D1.*(log(RatioRodCool)).^3);
TRodHeat = 1./(A1 + B1.*log(RatioRodHeat) + C1.*(log(RatioRodHeat)).^2 + D1.*(log(RatioRodHeat)).^3);

TSphHeat = 1./(A1 + B1.*log(RatioSphHeat) + C1.*(log(RatioSphHeat)).^2 + D1.*(log(RatioSphHeat)).^3);
%T3 =1./(A1 + B1.*log(ratioR23) + C1.*(log(ratioR23)).^2 + D1.*(log(ratioR23)).^3);
%Troom =1./(A1 +B1.*log(max(R2)/Rref) + C1.*(log(max(R2)/Rref)).^2 + D1.*(log(max(R2)/Rref)).^3);
Troom = 293.5;
Time1 = Time1 -Time1(1);
Tsmooth1 = movmean(T1(1:4000),20);
t1 = linspace(1,4000,length(Tsmooth1));
Fita1 = fit(t1', Tsmooth1,'exp1');

Trodcoolsmooth = movmean(TRodCool,20);
t2 = linspace(1,max(TimeRodCool),length(TimeRodCool));
FitR1 = fit(TimeRodCool,Trodcoolsmooth,'exp2');
figure 
clf;
hold on
plot(Time1(1:4000),Tsmooth1);
plot(Time1(1:4000),Fita1(1:4000));
hold off
figure
clf;
hold on
plot(TimeRodCool,Trodcoolsmooth);
plot(FitR1);
hold off
