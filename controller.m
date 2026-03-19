%=======================================================================
% Controller Design Project Samir Rathore 2024
%========================================================================
%--------Notes-----------
%Observing period is 2 minutes in length
%
%When controller activates, target star will be initally offset
%by up to +-3 arcminutes from the center of the FOV, with a small rate of
%change due to residual angular velocity (w) before controller is engaged
%
%Location of the target star in FOV is input as a constant yd to controller
%
%% Formulate Transfer Function G(s) from simulated flight test data
% 1
syms s I1 Bs Ks I2 

%Term multiplying theta1(s)
expr = I1*s^2+Bs*s+Ks - (Bs*s+Ks)^2/(I2*s^2+Bs*s+Ks);
expr = simplify(expand(expr));


%------2------

%Known values
I_tot = 1000;
I1 = I_tot/(1+1/3);
I2 = I_tot - I1;
syms Bs %These values need to produce damping between 0.003-0.006
syms Ks; %and a natural freq wn between 4.5-7.5 rad/s
syms Km; %Can be a value between 0.3-3
syms Tm; %|Tm| <= 0
syms s

UID = 9639;
[w, t] = testdata(UID);

%Symbolic expression for G(s)
G = simplify(Km*60*180*(I2*s^2 + Bs*s + Ks)/(pi*s^2*(I1*I2*s^2 + Bs*(I1+I2)*s + Ks*(I1+I2))));

%Plot the testdata
figure(1)
plot(t,w)

%Simplifed Equation for Natural Frequency
wn = sqrt((-Bs/375)^2 + (sqrt(4*375*2*Ks-(2*Bs)^2)/(2*375))^2);

%Simplified Equation for Damping 
damp = abs(-Bs/375)/wn;

%Change Values to match data
wn_val = 6.15;
damp_val = 0.0035;
Km = 1.39;
Ks = wn_val^2*375/2;
Bs = damp_val*375*sqrt(2*Ks/375);

%G(s) with nominal values 
s = tf('s');
G = (108*Km*(250*s^2 + Bs*s + Ks))/(5*pi*s^2*(375*s^2 + 2*Bs*s + 2*Ks));

%Y(s) with nominal values
U = 0.1;
Y = G*U;

%Calculate y(t) by taking inverse Laplace transform
[y,t] = impulse(Y,t);

% Numerically calculate y'(t) using finite differences
dt = t(2) - t(1); % Time step
y_prime = diff(y)/dt; % Finite differences for numerical derivative

%Plot the y'(t) numerical values
hold on
plot(t(2:end), y_prime)
legend('Data','Calculated')
hold off

%Numerical G(s)
Ks;
Km;
Bs;
G = (108*Km*(250*s^2 + Bs*s + Ks))/(5*pi*s^2*(375*s^2 + 2*Bs*s + 2*Ks))
%------3------

%Bode of Numerical G(s)
figure(2)
margin(G)

%% Repeated Zero/Pole Design

PM0 = 45;
w = 0.5;
PM = PM0 - w*0.1*180/pi;
phi = PM + 90;
p = -10*w;
anglez = phi/2 + angle(j*w-p)*180/pi;
z = -w/tand(anglez);

H = (s-z*10)*(s-z)^2/(s*(s-p)^2);


%% PI Lead

PM0 = 85;
w = 0.2;
PM = PM0 - w*0.1*180/pi;
phi = PM + 90;

phi = phi/2;
B = (1+sind(phi))/(1-sind(phi));
tau = 1/(w*sqrt(B));

H = (B*tau*s+1)^2/(s*(tau*s+1)^2);

%% Get L(s)

%L(s)
L0 = G*H;
k = 1/norm(evalfr(L0,w*j));
L = L0*k;


figure(3)
margin(L)
L_poles = roots(cell2mat(L.den)); 

%Nichols L(s)
figure(4)
nichols432(L)

%T(s)
T = L/(1+L);
T_poles = roots(cell2mat(T.den));

figure(5)
step(T)
stepinfo(T)
%% 


%S(s)
S = 1/(1+L);
evalfr(S,0);
figure(6)
margin(S)
peak = 20*log10(1/(2*sind(PM/2)));
%Si(s)
Si = G/(1+L);
figure(7)
margin(Si)

[Ad,Bd,Cd,Dd] = ssdata(c2d(H,0.1,'tustin'))


%% Stability Analysis
zpk(L)
zpk(H)
nyquist(L)

bodemag(T)

rlocus(L)
 %% Distubance
s = tf('s');
d0 = 6;
d1 = 150;
phi1 = pi;
w1 = 1.5*wn_val;

syms t
d = d0 + d1*sind(w1*t + phi1)
fplot(d,[0 100])

%% Robustnuss
taur = -4.8;
G0 = G/(taur*s+1);

delta = (exp(-s*0.1)*G/G0 -1)^-1;

bodemag(delta);
hold on
bodemag(L0/(1+L0))
legend('delta','T0')

%% Animation
clc

[t,yd,yma,ua] = simview(G);
