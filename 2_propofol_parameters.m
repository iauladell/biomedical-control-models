v1 = 15.05;
v2 = 30.6;
v3 = 191.1;
BIS0 = 100;
iniP1 = 0;
iniP2 = 0;
iniP3 = 0;
iniPe = 0;
kn = 60;
p = 10;
k10 = 0.08925;
k12 = 0.084;
k21 = 0.06875;
k13 = 0.031425;
k31 = 0.04125;
Ke = 0.459;
EC = 1.6;
y = 2;

Tfinal = 10;
dt = 0.01;
t = 0:dt:Tfinal;

m = 2;
b = 0;
rampa = m * t + b;

u = [t' rampa'];