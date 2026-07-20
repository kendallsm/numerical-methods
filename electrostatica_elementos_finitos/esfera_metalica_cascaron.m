%Kendall Salazar Molina C17155
%% PROBLEMA 2
% Esfera metálica a 0 V, rodeada de cascarón dieléctrico (εr = 10,
% radio externo Rd = 75 mm), entre placas a V = ±100 V.
% εr = 1 en el resto del espacio (2D).

clearvars;

% Dominio
L = 0.30;   % m
H = 0.20;   % m
Rec1 = [3;4; 0; L; L; 0; 0; 0; H; H];

% Esfera metálica (esto es importante es conductora)
R_m = 0.05;
x0  = 0.15;
y0  = 0.10;
C1 = [1; x0; y0; R_m; 0;0;0;0;0;0];

% Cascarón dieléctrico
R_d = 0.075; %radio
C2 = [1; x0; y0; R_d; 0;0;0;0;0;0];

% Geometría compuesta
gd = [Rec1, C1, C2];
ns = char('Rec1','C1','C2');
ns = ns';
sf = "Rec1 + C2 - C1";
[dl,bt] = decsg(gd, sf, ns);

figure(1);
pdegplot(dl,"FaceLabels","on","EdgeLabels","on");
axis equal;
grid on;
title('Geometría Problema 2 (F1,F2,F3 ; E1–E12)');

%Aplicamos el modelo

model = createpde();
geometryFromEdges(model,dl);

%ponemos los coeficientes de poisson

epsilon_0      = 8.8541878188e-12; % F/m
epsilon_r_out  = 1;   % aire
epsilon_r_shell= 10;  % cascarón dieléctrico

epsilon_out   = epsilon_0*epsilon_r_out;
epsilon_shell = epsilon_0*epsilon_r_shell;
sigma = 0;


specifyCoefficients(model,'m',0,'d',0,'a',0,'c',epsilon_out,  ...
                    'f',sigma,'Face',1);  % F1 aire
specifyCoefficients(model,'m',0,'d',0,'a',0,'c',epsilon_shell,...
                    'f',sigma,'Face',2);  % F2 cascarón
specifyCoefficients(model,'m',0,'d',0,'a',0,'c',epsilon_out,  ...
                    'f',sigma,'Face',3);  % F3 interior (metal, V=0)

% 4Condiciones de frontera

% Placas superior e inferior: ±100 V (igual que en el problema 1
Vplus  =  100.0;   % arriba
Vminus = -100.0;   % abajo

%Dirichlet

% Placa de arriba
applyBoundaryCondition(model,'dirichlet','Edge',3,'r',Vplus,'h',1);
% Placa de abajo
applyBoundaryCondition(model,'dirichlet','Edge',1,'r',Vminus,'h',1);

% Neumann
applyBoundaryCondition(model,'neumann','Edge',2,'g',0,'q',0);
applyBoundaryCondition(model,'neumann','Edge',4,'g',0,'q',0);

% Esfera metálica: V = 0 en frontera
applyBoundaryCondition(model,'dirichlet','Edge',[5 6 7 8],'r',0,'h',1);



%Construimos la malla

mesh = generateMesh(model,'Hmax',0.004);

figure(2);
pdemesh(model);
axis equal;
title('Malla FEM Problema 2');

%resolvemos el modelo

Sol = solvepde(model);
U   = Sol.NodalSolution;

%ploteamos el potencial
figure(3);
pdeplot(mesh,XYData=U,FaceAlpha=1,ColorMap='jet', ...
        ColorBar='on',Mesh='off');
axis equal;
xlabel('x (m)');
ylabel('y (m)');
title('Potencial eléctrico V(x,y) – Problema 2');

figure(4);
pdeplot(mesh,XYData=U,ZData=U,FaceAlpha=1,ColorMap='jet', ...
        ColorBar='on',Mesh='off');
xlabel('x (m)');
ylabel('y (m)');
zlabel('V (V)');
title('Superficie potencial – Problema 2');


% ploteamos el campo limpiando primero para que sea lo mas fiel posible
%y que no haya lineas de campo dentro del conductor

Ex = -Sol.XGradients;
Ey = -Sol.YGradients;

nodesMetal = findNodes(model.Mesh,'region','Face',3);  % Cara interior (conductor)
Ex_plot = Ex;
Ey_plot = Ey;
Ex_plot(nodesMetal) = 0;   % Campo cero en conductor
Ey_plot(nodesMetal) = 0;
% -----------------------------------------------------------

figure(5);
pdeplot(model.Mesh,FlowData=[Ex_plot Ey_plot]);
hold on;
pdegplot(dl,"EdgeLabels","off","FaceLabels","off");
hold off;
axis equal;
grid on;
xlabel("x (m)");
ylabel("y (m)");
title('Campo eléctrico \bfE (sin flechas dentro del conductor)');


%Ploteamos las equipotenciales

figure(6);
pdeplot(mesh,XYData=U,FaceAlpha=1,ColorMap='jet', ...
        ColorBar='on',Mesh='off',Contour='on',Levels=80);
hold on;
pdegplot(dl,"EdgeLabels","off","FaceLabels","off");
hold off;
axis equal;
xlabel('x (m)');
ylabel('y (m)');
title('Equipotenciales V(x,y) – Problema 2');
