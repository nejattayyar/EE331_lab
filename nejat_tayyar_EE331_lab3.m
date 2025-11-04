t=0:0.001:10;
x_1_t_plus = -1*exp(-1*t);
x_1_t_plus (t<0) = 0;
x_1_t_minus = -1*exp(-1*t);
x_1_t_minus (t<5)=0;
x_2_t_plus = -1*sin(2*pi*0.2*t+6/1000);
x_2_t_plus (t<5)=0;
x_2_t_minus = -1*sin(2*pi*0.2*t+6/1000);
x_2_t_minus (t<10) = 0;
x_1_t = x_1_t_plus - x_1_t_minus;
x_2_t = x_2_t_plus - x_2_t_minus;
x_t = x_1_t + x_2_t;
plot(t,x_t,'r');
j = sqrt(-1);
for i = -100:1:100
    a(i) = (1/10)*x_t(t)*exp(-1*j*i*(2*pi/10)*t)*0.001;
    t = t+(1/20);
end

