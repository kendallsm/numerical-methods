clearvars;
%Kendall Salazar Molina C17155
%PROBLEMA 2
R = 0.08;
r = 0.03;
%Definimos radios
C1 = [1;0;0;R;0;0;0;0;0;0];
C2 = [1;0;0;r;0;0;0;0;0;0];
%Definimos el rectangulo
gd = [C1,C2];
ns = char('C1','C2');
ns = ns'; 
sf = 'C1+C2';
[dl,bt] = decsg(gd,sf,ns);

figure(1);
pdegplot(dl,EdgeLabels="on",FaceLabels="on");
axis equal; 

model = createpde();

%Se incorpora la geometria al modelo
geometryFromEdges(model,dl);
%Se ingresan los coeficientes en este caso es la ecuación de poisson
%Nabla.(c*Nabla(U)) = sigma 
%m*d^2U/dt^2 + d*dU/dt - Nabla.(c*NablaU) + a*U = f

alpha1 = 1;
alpha2 = 0.5;
specifyCoefficients(model,'m',1,'d',0,'c',alpha1^2,'a',0,'f',0,'Face',1);
specifyCoefficients(model,'m',1,'d',0,'c',alpha2^2,'a',0,'f',0,'Face',2);

applyBoundaryCondition(model,'dirichlet','Edge',[1,2,3,4],'r',0,'h',1);

%Perturbación
a = 0.08;
b = 1e-5;
x0 = 0.05;
f =@(x,y) a*exp((-(x-x0).^2-y.^2)/b);
x = (-0.15:1e-4:0.15);
y = (-0.15:1e-4:0.15);
[X,Y] = meshgrid(x,y);

figure(2);
surf(X,Y,f(X,Y),EdgeColor="none");
xlim([-0.15 0.15]);
ylim([-0.15 0.15]);

%Definimos las condiciones iniciales
u0 = @(location) a*exp((-(location.x-x0).^2-(location.y).^2)/b);
du0 = @(location) 0*(location.x+location.y);

setInitialConditions(model,u0,du0);

%Se crea la malla
mesh = generateMesh(model,Hmax=0.005);

figure(3);
pdemesh(model,FaceAlpha=0.2);

%Resolvemos el modelo
t = (0:0.001:0.5);
R = solvepde(model,t);
u = R.NodalSolution;

%graficamos
umax = max(max(u));
umin = min(min(2));
Hf = figure(4);

for i =1:size(t,2)
    Hp = pdeplot(mesh,XYData= u(:,i),ZData=u(:,i),ZStyle="continuous",Mesh="off",ColorMap="jet");
    string = ['t =',num2str(t(i)),'s'];
    title(string);
    axis equal;
    xlabel('x(m)');
    ylabel('y(m)');
    zlabel('z(m)');
    zlim([-0.01 0.02]);
    clim([-0.01 0.01]);

    M(i) = getframe;
    pause(0.001);
end
%Esto es para la frecuencia de actualizacion de la simulacion
movie(M,5,20);