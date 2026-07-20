%Problema 1 Kendall Salazar Molina C17155
clearvars;
gm = fegeometry('ion_canon.stl');
figure(1)
pdegplot(gm,FaceLabels="on",FaceAlpha=0.5, EdgeLabels="on");
gm = fegeometry('ion_canon.stl');
figure(1)
pdegplot(gm,FaceLabels="on",FaceAlpha=0.5, EdgeLabels="on");
model = createpde();
importGeometry(model, 'ion_canon.stl');
model.Geometry.scale(0.001);   % escala de mm a m
%Definimos las constantes 
epsilon_0= 8.8541878188e-12; %F/m

specifyCoefficients(model,'m',0,'d',0,'a',0,'c',epsilon_0,'f', ...
    0, 'Face',1);


%Condiciones de frontera 

%Aplicando las condiciones de frontera a los bordes del espacio 
applyBoundaryCondition(model, 'neumann','Edge',2,'g',0,'q',0);
applyBoundaryCondition(model, 'neumann','Edge',14,'g',0,'q',0);
applyBoundaryCondition(model, 'neumann','Edge',18,'g',0,'q',0);
applyBoundaryCondition(model, 'neumann','Edge',45,'g',0,'q',0);

%Aplicando las condiciones a la primera placa 
V0=100;
applyBoundaryCondition(model,"dirichlet","Edge",1,"r",V0,"h",1);
applyBoundaryCondition(model,"dirichlet","Edge",3,"r",V0,"h",1);
applyBoundaryCondition(model,"dirichlet","Edge",6: 7,"r",V0,"h",1);

%Aplicando las condiciones
V1=80;
applyBoundaryCondition(model,"dirichlet","Edge",4:5,"r",V1,"h",1);
applyBoundaryCondition(model,"dirichlet","Edge",10 :13,"r",V1,"h",1);
applyBoundaryCondition(model,"dirichlet","Edge",17,"r",V1,"h",1);
applyBoundaryCondition(model,"dirichlet","Edge",21,"r",V1,"h",1);
V2=70;
applyBoundaryCondition(model,"dirichlet","Edge",8 :9,"r",V2,"h",1);
applyBoundaryCondition(model,"dirichlet","Edge",16,"r",V2,"h",1);
applyBoundaryCondition(model,"dirichlet","Edge",20,"r",V2,"h",1);
applyBoundaryCondition(model,"dirichlet","Edge",22,"r",V2,"h",1);
applyBoundaryCondition(model,"dirichlet","Edge",24,"r",V2,"h",1);
applyBoundaryCondition(model,"dirichlet","Edge",28:29,"r",V2,"h",1);
V3=50;
applyBoundaryCondition(model,"dirichlet","Edge",15,"r",V3,"h",1);
applyBoundaryCondition(model,"dirichlet","Edge",19,"r",V3,"h",1);
applyBoundaryCondition(model,"dirichlet","Edge",23,"r",V3,"h",1);
applyBoundaryCondition(model,"dirichlet","Edge",25,"r",V3,"h",1);
applyBoundaryCondition(model,"dirichlet","Edge",27,"r",V3,"h",1);
applyBoundaryCondition(model,"dirichlet","Edge",30,"r",V3,"h",1);
applyBoundaryCondition(model,"dirichlet","Edge",32,"r",V3,"h",1);
applyBoundaryCondition(model,"dirichlet","Edge",35,"r",V3,"h",1);
V4=20;
applyBoundaryCondition(model,"dirichlet","Edge",26,"r",V4,"h",1);
applyBoundaryCondition(model,"dirichlet","Edge",31,"r",V4,"h",1);
applyBoundaryCondition(model,"dirichlet","Edge",33,"r",V4,"h",1);
applyBoundaryCondition(model,"dirichlet","Edge",36:38,"r",V4,"h",1);
applyBoundaryCondition(model,"dirichlet","Edge",41:42,"r",V4,"h",1);
V5=0;
applyBoundaryCondition(model,"dirichlet","Edge",34,"r",V5,"h",1);
applyBoundaryCondition(model,"dirichlet","Edge",39:40,"r",V5,"h",1);
applyBoundaryCondition(model,"dirichlet","Edge",43:44,"r",V5,"h",1);
applyBoundaryCondition(model,"dirichlet","Edge",46:48,"r",V5,"h",1);

%generamos la malla
mesh = generateMesh(model,'Hmax',0.005);
figure(2);
pdemesh(model);
axis equal;

%Solucionamos el modelo
Sol = solvepde(model);
U =Sol.NodalSolution;
%graficamos
figure(3);
pdeplot(mesh, XYData=U, FaceAlpha=1, ...
    ColorMap='jet',ColorBar='on',Mesh='off');
axis equal;
xlabel("x(m)");
ylabel("y(m)");
title("Potencial electrico");