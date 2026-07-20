%Kendall Salazar Molina C17155
clearvars;
%PROBLEMA 3

gm = multicylinder(10,[50 15 50],'ZOffset',[-50-15/2 -15/2 15/2]); % radio 10 mm
%Geometría dada
figure(1);
pdegplot(gm,"FaceLabels","on","CellLabels","on","FaceAlpha",0.4);
axis equal;
view(135,30);
title('Geometría barra Cu–Fe–Cu (Problema 3)');
%Construimos
model = createpde();
model.Geometry = gm;


% Difusividades térmicas
alpha_Cu = 111e-3;  % cobre
alpha_Fe =  23e-3;  % hierro


specifyCoefficients(model,'m',0,'d',1,'a',0,'c',alpha_Cu,'f',0,'Cell',1);
specifyCoefficients(model,'m',0,'d',1,'a',0,'c',alpha_Fe,'f',0,'Cell',2);
specifyCoefficients(model,'m',0,'d',1,'a',0,'c',alpha_Cu,'f',0,'Cell',3);

%Condiciones de frontera
T_source  = 300;  % °C
T_initial =  20;  % °C
hotFace = 1;  
% Dirichlet en la cara caliente
applyBoundaryCondition(model,'dirichlet','Face',hotFace,'r',T_source,'h',1);

allFaces   = 1:model.Geometry.NumFaces;
otherFaces = setdiff(allFaces, hotFace);
applyBoundaryCondition(model,'neumann','Face',otherFaces,'g',0,'q',0);


setInitialConditions(model,T_initial);

mesh = generateMesh(model,'Hmax',3);

figure(2);
pdemesh(model,'FaceAlpha',0.4);
axis equal;
view(135,30);
title('Malla FEM – Problema 3');

%le subi el tiempo de 20000 a 100000 para que se pueda ver mejor la
%simulacion
t = 0:100:100000;   % s
%resolvemos
tic;
R = solvepde(model,t);
toc;

T = R.NodalSolution;  



Nskip = 5;   % cada 5 pasos

figure(3);
for k = 1:Nskip:length(t)
    pdeplot3D(model,'ColorMapData',T(:,k),'FaceAlpha',0.8);
    view(135,30);
    axis equal;
    xlabel('x (mm)');
    ylabel('y (mm)');
    zlabel('z (mm)');
    title(sprintf('Distribución de T en t = %g s', t(k)));
    caxis([T_initial T_source]);
    colorbar;
    drawnow;
end
