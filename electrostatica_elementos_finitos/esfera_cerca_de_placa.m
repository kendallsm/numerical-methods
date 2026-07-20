clearvars;
%Kendall Salazar Molina C17155
%Geometria
Lg = 0.2; 
Hg = 0.2;

bar_a = 0.004;  
bar_l = 0.1;   

Cr = 0.025;
d = 0.07;

% Rectangulo
Cx = Lg/2;  
Cy = Hg/2;  

% Geometría compuesta
a_total = bar_a + d + 2*Cr;  
L_total = bar_l;

% Centramos
x1 = Cx - a_total/2;      
y1 = Cy - bar_l/2;      

% rectángulo
R = [3;4;0;Lg;Lg;0;0;0;Hg; Hg];

%Barra vertical 
Bar = [3;4;x1;x1+bar_a;x1+bar_a;x1;y1;y1;y1+bar_l;y1+bar_l];

%Círculo
xc = x1 + bar_a + d;
yc = Cy;

C1 = [1;xc;yc;Cr;0;0;0;0;0;0];


gd = [R, Bar, C1];
ns = char('R','Bar','C1');
ns = ns';
sf = 'R-Bar-C1';

dl = decsg(gd, sf, ns);

figure(1);
pdegplot(dl,'EdgeLabels','on','FaceLabels','on');
axis equal; 
grid on; 

 

%Creamos el modelo
model = createpde();
geometryFromEdges(model,dl);
%Se ingresan los coeficientes

epsilon_0 = 8.8541878188e-12;%F/m

sigma = 0;

specifyCoefficients(model,'m',0,'d',0,'a',0,'c',epsilon_0,'f',sigma,'Face',1);

%Condiciones de Dirichlet
V0 =100;
V1 = 75;
applyBoundaryCondition(model,'dirichlet','Edge',9:12,'r',V0,'h',1);
applyBoundaryCondition(model,'dirichlet','Edge',5:8,'r',V1,'h',1);
%Condiciones de Neumann
applyBoundaryCondition(model,'neumann','Edge',1:4,'g',0,'q',0);
%Creamos la grilla
mesh = generateMesh(model,"Hmax",0.005);

figure(2);
pdemesh(model);
axis equal;
%Resolvemos el modelo
Sol = solvepde(model);

U = Sol.NodalSolution;
%ploteamos el potencial
figure(3); 
pdeplot(mesh,XYData=U,FaceAlpha=1,ColorMap='jet',ColorBar='on',Mesh='off');
axis equal;
xlabel('x(m)');
ylabel('y(m)');

figure(4); 
pdeplot(mesh,XYData=U,ZData=U,FaceAlpha=1,ColorMap='jet',ColorBar='on',Mesh='off');
xlabel('x(m)');
ylabel('y(m)');
title('Potencial – Problema 3');
%ploteamos el campo
Ex = -Sol.XGradients;
Ey = -Sol.YGradients;

figure(5);
pdeplot(mesh,FlowData=[Ex,Ey]);
hold on;
pdegplot(dl,'EdgeLabels','off','FaceLabels','off');
hold off;
xlabel('x(m)');
ylabel('y(m)');
title('Campo eléctrico – Problema 3');
%agregamos las equipotenciales

figure(6);
pdeplot(mesh,XYData=U,FaceAlpha=0.5,ColorMap='jet',...
    ColorBar='on',Mesh='off',Contour='on',Levels=100);
hold on;
pdegplot(dl,'EdgeLabels','off','FaceLabels','off');
hold off;
xlabel('x(m)');
ylabel('y(m)');
title('Equipotenciales – Problema 3');