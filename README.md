# Numerical Methods

Colección personal de código de **métodos numéricos** aplicados a problemas de
física: integración numérica, ecuaciones diferenciales ordinarias y parciales,
electrostática por elementos finitos y un proyecto de dinámica cuántica. El
código está en **MATLAB** (con un caso de estudio en COMSOL) y está organizado
**por tema**
## Estructura

```
numerical-methods/
├── integracion_numerica/               Simpson 2D adaptativo y Monte Carlo
├── edos_runge_kutta/                   EDOs resueltas con Runge-Kutta 4
├── edps_diferencias_finitas/           Laplace, Poisson y calor por diferencias finitas
├── electrostatica_elementos_finitos/   Electrostática con la PDE Toolbox de MATLAB
├── caso_estudio_comsol/                Modelos COMSOL, geometría CAD y resultados
└── proyecto/                           Dinámica de dos espines (ecuación de Schrödinger)
```

## Contenido por tema

### `integracion_numerica/`
Integración numérica en 2D y 3D.
- `Int_Simpson_2D_adapt_variable.m` — función de Simpson 2D adaptativo con límites variables.
- `integral_doble_simpson.m` — integral doble sobre una región circular usando Simpson 2D.
- `momento_inercia_uniforme.m` — momento de inercia de una pieza con densidad uniforme.
- `momento_inercia_densidad_variable.m` — el mismo cálculo con densidad variable.
- `monte_carlo_3d.m` — integración por Monte Carlo en 3D.

### `edos_runge_kutta/`
Ecuaciones diferenciales ordinarias con Runge-Kutta de 4.º orden.
- `RK4.m` — implementación del integrador RK4 (para el oscilador).
- `ode_primer_orden.m` — EDO de primer orden con solución analítica de referencia.
- `van_der_pol.m` — oscilador de Van der Pol (EDO no lineal de 2.º orden).
- `electron_campo_magnetico.m` — trayectoria de un electrón en un campo magnético.
- `ode_no_lineal.m` — EDO no lineal forzada.
- `oscilador_amortiguado.m` — oscilador con distintos amortiguamientos (usa `RK4.m`).

### `edps_diferencias_finitas/`
Ecuaciones diferenciales parciales por diferencias finitas.
- `laplace_2d.m` — ecuación de Laplace 2D con condiciones de Dirichlet.
- `poisson_2d.m` — ecuación de Poisson 2D con término fuente.
- `laplace_placas_paralelas.m` — potencial entre placas por iteración.
- `ecuacion_calor_1d.m` — ecuación de calor 1D (esquema explícito).

### `electrostatica_elementos_finitos/`
Electrostática resuelta con la **PDE Toolbox** de MATLAB (elementos finitos).
- `esfera_dielectrica_2d.m` — esfera dieléctrica en un campo uniforme (2D).
- `esfera_metalica_cascaron.m` — esfera metálica con cascarón dieléctrico.
- `esfera_cerca_de_placa.m` — esfera metálica cerca de una placa.
- `esfera_dielectrica_3d.m` — versión 3D de la esfera dieléctrica.
- `canon_de_iones.m` — geometría importada (`ion_canon.stl`).
- `condensador_coaxial.m` — condensador coaxial.
- `barra_cu_fe_cu.m` — barra Cu–Fe–Cu en 3D.
- Archivos `.stl` — geometrías usadas por los scripts.

### `caso_estudio_comsol/`
Modelos de COMSOL, geometría CAD (Inventor/STEP) y PDFs con resultados del caso
de estudio de campo magnético. **Nota:** contiene archivos binarios pesados (uno
de ~12 MB).

### `proyecto/`
Proyecto: evolución temporal de un sistema de **dos espines** resolviendo la
ecuación de Schrödinger con RK4.
- `schrodinger_2espines.m` — script principal.
- `RK4.m` — integrador RK4 (versión para el estado cuántico).
- `hamiltonian.m` — construye el Hamiltoniano del sistema.

## Requisitos

- **MATLAB**, con la **PDE Toolbox** para la carpeta de elementos finitos.
- **COMSOL Multiphysics** para abrir los archivos `.mph` del caso de estudio.



