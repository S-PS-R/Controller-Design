function u = control(yd,y)
%control.m- Samir Rathore 2024

%-----------Controller Design Restrictions---------
% |Tm(t)| <= 0.2 N-m
% Must be a single unique mag cross freq (gamma)
% Nichols plot for L(s) must never enter a box extending from -6dB to 6dB and -210 to -150 degrees

    persistent x Ad Bd Cd Dd

  
    if isempty(x)
         Ad = [2.4409   -1.9599    0.5190;
               1         0         0;
               0         1         0];
         Bd = [0.1082;   -0.2203;   0.1122];
         Cd = [0.1082   -0.2203    0.1122];
         Dd = 0.0372;
         x = zeros(size(Ad,1),1);
     end
   
    %Compute U
    e = yd-y;
    u = Cd*x + Dd*e;
    x = Ad*x + Bd*e

end