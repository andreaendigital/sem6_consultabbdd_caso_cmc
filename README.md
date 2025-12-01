# Caso de Estudio: Comercial Manager Consultants CMC

A partir de un caso planteado, tendrás que utilizar sentencias para realizar algunos reportes de interés, para obtener información de análisis en un formato y orden específico. 

## Descripción del Proyecto :scroll:

⭐⭐ Caso planteado: 

En las últimas 3 décadas, el servicio de asesorías a empresas en general ha presentado un sostenido incremento en Chile. Para satisfacer las necesidades de este rubro, en el año 2007 un grupo de inversionistas crea la empresa “Comercial Manager Consultants” de ahora en adelante CMC, para entregar la mejor calidad de servicios, confianza y seguridad al cliente marcando la diferencia en el mercado a nivel nacional e internacional. 
Su propósito es proveer de un servicio de excelencia en asesoría para todo tipo de empresa con el objetivo de mantener una relación a largo plazo con sus clientes basadas en la confianza, la transparencia y la calidad respaldado por un equipo humano altamente calificado. Las consultorías otorgadas por CMC tienen por finalidad ayudar a los clientes a alcanzar sus objetivos empresariales mediante el aporte de soluciones efectivas, basadas en una combinación de innovación y prácticas aceptadas por la industria. Es un servicio de valor agregado que, bien realizado, tiene un papel importante en el despliegue de una empresa. 
Durante los últimos años CMC ha tenido un crecimiento explosivo debido al éxito de sus operaciones y al hecho de que es una empresa altamente valorada por sus clientes. Dicho éxito también se ha visto reflejado en las políticas empresariales destinadas a remunerar apropiadamente a los consultores que prestan los servicios a través de la empresa. Conste que a los profesionales además se les paga un sueldo mensual acordado en el momento de su contratación. Específicamente, durante este año, se ha estado tratando de poner en marcha un nuevo módulo asociado a la gestión de personas, cuyo propósito es determinar las asignaciones definitivas que se pagarán mensualmente a los consultores que hayan realizado asesorías en el mes respectivo. Se entiende como asesoría realizada aquella que ya está finalizada al mes y año que se realizan los procesos de CMC. 
Los beneficios actuales se calculan manualmente, modalidad que provoca muchos errores y que la Gerencia está empeñada en modificar. Ha decidido contratar personal externo para desarrollar este módulo.


Paso 1: Creación y poblado de tablas del Modelo Relacional

<img width="1282" height="834" alt="Captura de pantalla 2025-12-01 163535" src="https://github.com/user-attachments/assets/553669b8-612d-4672-be11-71f26f456812" />


El caso adjuntaba un script para la creación y poblamiento de tablas *

### ✨Requisitos   ✨

Paso 2: Casos
A continuación, se detallan los casos que debes completar:


👉 Caso 1: Reportería de Asesorías

Especificación de Requerimientos o reglas
La Gerencia de CMC desea identificar a los profesionales que han diversificado su experiencia realizando asesorías tanto para empresas del sector Banca como para aquellas del sector Retail. Con ello se busca valorar la versatilidad de los consultores en distintos segmentos del mercado.
Se requiere un informe que no solo identifique a los profesionales versátiles que han trabajado en empresas del sector Banca (código 3) y del sector Retail (código 4), sino que además presente la siguiente información para cada uno:
- Identificador del profesional.
- Nombre completo (combinación de apellido paterno, apellido materno y nombre).
- Número de asesorías realizadas en el sector Banca y el monto total de honorarios acumulados en ese sector.
- Número de asesorías realizadas en el sector Retail y el monto total de honorarios acumulados en ese sector.
- Total de asesorías realizadas (suma de ambas áreas) y el total de honorarios.


👉 Caso 2: Resumen de Honorarios

La Gerencia requiere generar y almacenar un reporte mensual que resuma la actividad de asesorías finalizadas durante un periodo determinado.

El reporte debe incluir, para cada profesional que haya culminado asesorías ese mes:
- Identificador del profesional.
- Nombre completo (apellido paterno, apellido materno y nombre).
- Nombre de la profesión (según la tabla profesión).
- Comuna de residencia del profesional (según la tabla comuna).
- Número de asesorías realizadas en abril del año pasado, considerando hoy la ejecución del proceso.
- Monto total acumulado en honorarios.
- Honorario promedio de las asesorías.
- Honorario mínimo y honorario máximo obtenidos en ese mes.
- 
Es importante para CMC que los valores siempre estén redondeados, por definición la tabla de reporte debe tener la nomenclatura “REPORTE_MES”.

Este reporte permitirá a la Gerencia tener una visión más completa de la actividad mensual de los consultores, facilitando el análisis del desempeño y la asignación de recursos.



👉Caso 3:Modificación de Honorarios

Como parte del nuevo módulo de gestión de personas, la Gerencia de CMC desea incentivar a los profesionales que hayan demostrado una alta actividad en asesorías durante marzo del año pasado. Es decir, si se ejecuta el proceso en el 2022, se calculan las asesorías del año 2021.
En concreto, actualizar el sueldo de los profesionales cuando se cumpla la condición:
- Si un profesional ha finalizado asesorías en marzo del año pasado a la ejecución del reporte y el total de honorarios acumulados durante ese periodo es menor a $1.000.000, se incrementará su sueldo en un 10%.
- Si el monto total acumulado de honorarios de esas asesorías es igual o supera $1.000.000, se aplicará un incremento adicional, de modo que el sueldo se incremente en un 15%.
- 
Para corroborar el proceso, genere un reporte como el que se indica en la Figura 4 que calcule:
- Total de honorarios por asesorías realizadas en marzo del año pasado
- Sueldo actual del profesional.
- Ejecute el proceso ANTES de actualizar el sueldo y ejecute el proceso DESPUÉS de actualizar el sueldo y compare los resultados.

A partir de lo expuesto anteriormente, construye la sentencia SQL considerando los siguientes requerimientos: 
- El proceso de cálculo deberá actualiza la columna SUELDO de la tabla “PROFESIONAL”.
- La sentencia SQL deberá contener: 
  o	Sentencias DML
  o	Funciones SQL de una fila: caracteres, numéricas, fecha, manejo de nulos, condicionales y/o conversión, anidado de funciones.
  o	Joins de tablas.
  o	Grupos de datos.
  o	Restricción de datos.
- No aplica el uso de la cláusula WITH.



Requerimientos Generales

A partir de lo expuesto anteriormente, construye la sentencia SQL considerando los siguientes requerimientos: 
- Debes considerar los alias de cada columna.
- Se deben respetar los formatos de cada columna de las FIguras que adjuntó el caso
- La sentencia SQL deberá contener: 
  o Funciones SQL de una fila: caracteres, numéricas, fecha, manejo de nulos, condicionales y/o conversión.
  o Funciones de grupo.
  o Grupo de datos y restricción de grupos de datos.
  o Cláusulas de ordenamiento
- No aplica el uso de la cláusula WITH.


## Solución planteada:

Caso 1

<img width="1049" height="790" alt="Captura de pantalla 2025-12-01 152730" src="https://github.com/user-attachments/assets/dde3d439-6c9b-491f-abec-b067587dc8b9" />
<img width="1051" height="457" alt="Captura de pantalla 2025-12-01 152738" src="https://github.com/user-attachments/assets/b2695785-d0ee-460f-9f8a-a6ef5d59dcf9" />


Caso 2

<img width="1256" height="549" alt="Captura de pantalla 2025-12-01 154059" src="https://github.com/user-attachments/assets/4b047cea-4e53-45c6-b731-3a91a0dbe98e" />


Caso 3
Antes del update

<img width="408" height="553" alt="Captura de pantalla 2025-12-01 154211" src="https://github.com/user-attachments/assets/2f8a681d-7a55-4069-94ce-32718d6b1076" />

Después del update

<img width="398" height="589" alt="Captura de pantalla 2025-12-01 163404" src="https://github.com/user-attachments/assets/e5acbbc6-9501-43f0-8b9d-128112060349" />


## Autora ⚡ 

- **Andrea Rosero** ⚡  - [Andrea Rosero](https://github.com/andreaendigital)
