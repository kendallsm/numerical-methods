clearvars; %Kendall Salazar Molina C17155
%----------------------------------------------------------------------
% PROBLEMA 1:
% Esfera de radio R = 50 mm con εr = 10 entre placas a V = ±100 V
% Epsilon_r = 1 en el resto del espacio (2D)
%----------------------------------------------------------------------


L = 0.30;   % Largo del dominio (m)  
H = 0.20;   % Alto del dominio (m)   

% Rectángulo 
Rec1 = [3;4; 0; L; L; 0; 0; 0; H; H];

% Círculo 
R1 = 0.05;               % Radio de la esfera
x0 = 0.15;               % Centro en x
y0 = 0.10;               % Centro en y
C1 = [1; x0; y0; R1; 0;0;0;0;0;0];

% Matrices de geometría
gd = [Rec1, C1];
ns = char('Rec1','C1');
ns = ns';
sf = "Rec1 + C1";        % Unión: rectángulo + círculo -> 2 caras
dl = decsg(gd, sf, ns);

% Verificamos
figure(1);
pdegplot(dl,"EdgeLabels","on","FaceLabels","on");
axis equal;
grid on;
title('Geometría: dominio + esfera dieléctrica');

%Creamos el modelo
model = createpde();
geometryFromEdges(model,dl);

%Coeficientes dados
epsilon_0 = 8.8541878188e-12; % F/m
epsilon_r1 = 1;   % Medio exterior
epsilon_r2 = 10;  % Esfera dieléctrica

epsilon1 = epsilon_0*epsilon_r1;
epsilon2 = epsilon_0*epsilon_r2;
sigma = 0;

% Cara exterior (aire)
specifyCoefficients(model,'m',0,'d',0,'a',0,'c',epsilon1,'f',sigma,'Face',1);
% Cara interior (dieléctrico)
specifyCoefficients(model,'m',0,'d',0,'a',0,'c',epsilon2,'f',sigma,'Face',2);

%Condiciones de frontera
Vplus  = 100.0;   % placa superior
Vminus = -100.0;  % placa inferior

% Dirichlet: V = +100 V
applyBoundaryCondition(model,'dirichlet','Edge',3,'r',Vplus,'h',1);
% Dirichlet: V = -100 V
applyBoundaryCondition(model,'dirichlet','Edge',1,'r',Vminus,'h',1);

% Neumann homogénea
applyBoundaryCondition(model,'neumann','Edge',2,'g',0,'q',0);
applyBoundaryCondition(model,'neumann','Edge',4,'g',0,'q',0);

%Creamos la malla
mesh = generateMesh(model,'Hmax',0.005);
figure(2);
pdemesh(model);
axis equal;
title('Malla FEM');

%Resolvemos poisson
Sol = solvepde(model);
U = Sol.NodalSolution;

Ploteamos el potencial
figure(3);
pdeplot(mesh, XYData=U, FaceAlpha=1, ColorMap='jet', ...
        ColorBar='on', Mesh='off');
axis equal;
xlabel("x (m)");
ylabel("y (m)");
title('Potencial eléctrico V(x,y) (vista 2D)');

figure(4);
pdeplot(mesh, XYData=U, ZData=U, FaceAlpha=1, ColorMap='jet', ...
        ColorBar='on', Mesh='off');
xlabel("x (m)");
ylabel("y (m)");
zlabel("V (V)");
title('Superficie potencial (3D)');

%Ploteamos el campo
Ex = -Sol.XGradients;
Ey = -Sol.YGradients;

figure(5);
pdeplot(mesh,FlowData=[Ex,Ey]);
hold on;
pdegplot(dl,"EdgeLabels","off","FaceLabels","off");
hold off;
axis equal;
grid on;
xlabel("x (m)");
ylabel("y (m)");
title('Campo eléctrico \bfE (líneas de flujo)');

%Agregamos las lineas equipotenciales
figure(6);
pdeplot(mesh, XYData=U, FaceAlpha=1, ColorMap='jet', ...
        ColorBar='on', Mesh='off', Contour='on', Levels=50);
hold on;
pdegplot(dl,"EdgeLabels","off","FaceLabels","off");
hold off;
axis equal;
xlabel("x (m)");
ylabel("y (m)");
title('Equipotenciales de V(x,y)');
