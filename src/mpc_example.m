%Parameter
m = 1;
k = 2.1;
d = 0.7;

A = [0  1 ;-k/m -d/m;];
B = [0; 1/m];
C = [1 0];

%Anfangswerte
x0 = [0.1; 0];
u = 0;

%Matrizen
M = [C*A; C*A^2; C*A^3; C*A^4; C*A^5; C*A^6; C*A^7; C*A^8; C*A^9; C*A^10];
N = [C*Matr(A,1)*B; C*Matr(A,2)*B; C*Matr(A,3)*B; C*Matr(A,4)*B; C*Matr(A,5)*B;
     C*Matr(A,6)*B; C*Matr(A,7)*B; C*Matr(A,8)*B; C*Matr(A,9)*B; C*Matr(A,10)*B];

P(:,1) = [C*Matr(A,1)*B; C*Matr(A,2)*B; C*Matr(A,3)*B; C*Matr(A,4)*B; C*Matr(A,5)*B;
          C*Matr(A,6)*B; C*Matr(A,7)*B; C*Matr(A,8)*B; C*Matr(A,9)*B; C*Matr(A,10)*B];
P(:,2) = [0; C*Matr(A,1)*B; C*Matr(A,2)*B; C*Matr(A,3)*B; C*Matr(A,4)*B; C*Matr(A,5)*B;
             C*Matr(A,6)*B; C*Matr(A,7)*B; C*Matr(A,8)*B; C*Matr(A,9)*B];
P(:,3) = [0; 0; C*Matr(A,1)*B; C*Matr(A,2)*B; C*Matr(A,3)*B; C*Matr(A,4)*B;
                C*Matr(A,5)*B; C*Matr(A,6)*B; C*Matr(A,7)*B; C*Matr(A,8)*B];
P(:,4) = [0; 0; 0; C*Matr(A,1)*B; C*Matr(A,2)*B; C*Matr(A,3)*B; C*Matr(A,4)*B;
                   C*Matr(A,5)*B; C*Matr(A,6)*B; C*Matr(A,7)*B];

Q = eye(10);
R = eye(4);

%Vektoren
ref = [0.5; 0.7; 1; 1; 1; 1; 1; 1; 1; 1];
e = M*x0 + N*u - ref;   

%K-Matrix
K_MPC = inv(P'*Q*P+R)*P'*Q';

u_opt = K_MPC*e;
         
               
               