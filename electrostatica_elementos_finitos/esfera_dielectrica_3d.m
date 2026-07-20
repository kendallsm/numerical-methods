%Kendall Salazar Molina C17155
clearvars;

%Importamos la geometría
gm = fegeometry("Esfera_entre_placas.stl");
figure(1);
pdegplot(gm,FaceLabels="on",CellLabels="on",FaceAlpha=0.5);
axis equal;

%creamos el modelo
model=createpde();
%Se agrega la geometria al modelo 
importGeometry(model,"Esfera_entre_placas.stl");

%coeficientes dados 
epsilon_r=10;
epsilon_0= 8.8541878188e-12; %F/m
epslion1 = epsilon_0*epsilon_r;
sigma = 0;
specifyCoefficients(model,'m',0,'d',0,'a',0,'c',epsilon_0,'f', ...
    sigma, 'Cell',2);
specifyCoefficients(model,'m',0,'d',0,'a',0,'c',epslion1,'f', ...
    sigma, 'Cell',1);

%Condición de dirichlet
V1=100.0;
applyBoundaryCondition(model, 'dirichlet', 'Face', 3, 'r', V1, 'h', 1);
V2= -100.0;
applyBoundaryCondition(model, 'dirichlet', 'Face', 5, 'r', V2, 'h', 1);
%Condición de neumann
applyBoundaryCondition(model, 'neumann','Edge',2,'g',0,'q',0);
applyBoundaryCondition(model, 'neumann','Edge',4,'g',0,'q',0);
applyBoundaryCondition(model, 'neumann','Edge',6:7,'g',0,'q',0);
mesh = generateMesh(model);

%graficamos la grilla
figure(2);
pdemesh(model,"FaceAlpha",0.2);
axis equal;
%resolvemos el modelo
Sol = solvepde(model);
U =Sol.NodalSolution;

Ex = -Sol.XGradients;
Ey = -Sol.YGradients;
Ez = -Sol.ZGradients;

%Graficamos el potencial
pdeplot3D(mesh,ColorMapData=U,FaceAlpha=0.7);
axis equal;
xlabel("x");
ylabel("y");
zlabel("z");
title('Potencial – Problema 4');

%graficamos el campo electrico 
figure(3);
pdeplot3D(mesh,FlowData=[Ex Ey Ez]);
hold on;
pdegplot(gm,FaceLabels="off",FaceAlpha=0.5);
hold off;
axis equal;
xlabel("x");
ylabel("y");
zlabel("z");
title('Campo eléctrico – Problema 4');
