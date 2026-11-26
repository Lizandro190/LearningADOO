#set page(paper: "a4", margin: 2cm)
#set text(font: "New Computer Modern", size: 11pt)

#set par(justify: true)

== Capitulo 2. Desarollo Iterativo

Un *proceso de desarrollo de software* describe un enfoque para construir, desarollar y mantener software.

UP adopta un *desarollo iterativo* y este tiene un enfoque, en organizar el desarollo en series pequeñas de duracion ajustada llamadas iteraciones, el resultado de cada una es un sistema probado, integrado y executable. Cada iteracion contiene su propio analisis de requerimientos, diseño, implementación y actividades de prueba.

El ciclo de vida iterativo esta basado en el crecimiento y refinamiento de un sistema atraves de multiples iteraciones, con un ciclo de retroalimentacion y adaptacion como nucleo que conduce hacia un sistema adecuado. El sistema crece incrementalmente atraves del tiempo, iteracion tras iteracion, es por eso que este enfoque tambien es conocido como *desarollo iterativo incremental*.

#figure(
  align(center)[
    #image("imagenes/proceso_iterativo_incremental.png", width: 75%)
  ],
)

El desarrollo iterativo se basa en una actitud de acoger el cambio y la adaptación como impulsores inevitables y, de hecho, esenciales. 

Cada iteración implica elegir un pequeño subconjunto de los requisitos y diseñar, implementar y probar rápidamente. En las primeras iteraciones, la elección de los requisitos y el diseño puede no ser exactamente lo que se desea en última instancia. Pero el hecho de dar rápidamente un pequeño paso, antes de que se finalicen todos los requisitos o se defina especulativamente el diseño completo, conduce a una retroalimentación rápida: retroalimentación de los usuarios, los desarrolladores y las pruebas

En lugar de especular sobre los requisitos o el diseño correctos, la retroalimentación que proviene de construir y probar algo de manera realista proporciona una perspectiva práctica crucial y una oportunidad para modificar o adaptar la comprensión de los requisitos o del diseño.

Es mejor resolver y probar las decisiones de diseño arriesgadas y críticas temprano en lugar de tarde, y el desarrollo iterativo proporciona el mecanismo para ello.

Con las primeras iteraciones la desviación respecto al "camino verdadero" del sistema (en términos de sus requisitos y diseño finales) será mayor que en las iteraciones posteriores. Con el tiempo, el sistema converge hacia ese camino.

#figure(
  align(center)[
    #image("imagenes/convergencia_producto_deseado.png", width: 75%)
  ],
)

Algunos de los beneficios del enfoque de desarollo iterativo son.

#figure(
  align(center)[
    #image("imagenes/beneficios_desarrollo_iterativo.png", width: 75%)
  ],
)

=== Duracion de una iteracion

Lo aconsejable es dure 2 semanas porque de este modo se puede mantener el enfoque de trabajo de matener cada paso sencillo, ademas de poder recibir retroalimentacion rapidamente para adaptarse a lo que el cliente desea, si el tiempo es menor que dos semanas es muy poco para hacer un avanze pequeño pero significativo y si dura mas de dos semanas se corre el riesgo de construir funcionalidades que realmente no son deseadas.

=== Buenas practicas en el unified process

#figure(
  align(center)[
    #image("imagenes/conceptos_clave_up.png", width: 75%)
  ],
)

=== Fases de UP

*Inception*: visión aproximada, caso de negocio, alcance y estimaciones vagas.

*Elaboration*: visión refinada, implementación iterativa de la arquitectura central, resolución de los riesgos altos, identificación de la mayoría de los requisitos y del alcance, y estimaciones más realistas.

*Construction*: implementación iterativa de los elementos restantes de menor riesgo y más sencillos, y preparación para el despliegue.

*Transition*: pruebas beta y despliegue.

Las fases de UP no deben de verse como una parte en la que se realiza un solo trabajo, como en el enfoque cascada si no mas bien que describe cual es la actividad central durante ese periodo, pero se siguen realizado todas las actividades al mismo tiempo.

#figure(
  align(center)[
    #image("imagenes/ciclo_vida_up.png", width: 75%)
  ],
)

=== Disciplinas de UP

Una disciplina es un conjunto de actividades (y artefactos relacionados) dentro de un área temática, como las actividades correspondientes al análisis de requisitos.

En UP, un artefacto es el término general utilizado para cualquier producto de trabajo: código, gráficos web, esquemas de bases de datos, documentos de texto, diagramas, modelos, entre otros.

Hay muchas disciplinas en UP pero un ejemplo de algunas de ellas son:

*Modelado del negocio* (Business Modeling): Cuando se desarrolla una sola aplicación, incluye el modelado de objetos del dominio. En análisis de negocios a gran escala o en la reingeniería de procesos empresariales, incluye el modelado dinámico de los procesos de negocio de toda la organización.

*Requisitos* (Requirements): Análisis de los requisitos de una aplicación, como la elaboración de casos de uso y la identificación de requisitos no funcionales.

*Diseño* (Design): Comprende todos los aspectos del diseño, incluida la arquitectura general, los objetos, las bases de datos, las redes y otros elementos.

#figure(
  align(center)[
    #image("imagenes/disciplinas_iteraciones.png", width: 75%)
  ],
)

Durante una iteración se trabaja en la mayoría o en todas las disciplinas. Sin embargo, el esfuerzo dedicado a cada una cambia con el tiempo. Las primeras iteraciones suelen dar mayor importancia a los requisitos y al diseño, mientras que las posteriores les dedican menos esfuerzo, a medida que los requisitos y el diseño principal se estabilizan mediante un proceso de retroalimentación y adaptación.

#figure(
  align(center)[
    #image("imagenes/disciplinas_fases.png", width: 75%)
  ],
)

=== Caso de desarollo

El Caso de Desarrollo (Development Case) es un documento que especifica qué artefactos de UP se utilizarán en un proyecto. No todos los proyectos necesitan los mismos artefactos, ya que estos dependen del tipo de sistema y de sus necesidades. Sirve para seleccionar y documentar qué elementos de UP se utilizarán durante el desarrollo de un proyecto.

#figure(
  align(center)[
    #image("imagenes/caso_desarollo.png", width: 75%)
  ],
)

=== El unified process agil

Existen dos tipos de procesos de desarrollo:

*Pesado*: Utiliza muchos documentos, controles estrictos y una planificación detallada a largo plazo.

*Agil*: Utiliza menos documentación, permite cambios y se adapta mediante iteraciones.

UP no fue diseñado para ser un proceso pesado, sino para aplicarse de manera ágil.

Para lograrlo:

- Utiliza únicamente los artefactos necesarios.
- Los requisitos y diseños evolucionan durante las iteraciones.
- No planifica detalladamente todo el proyecto desde el principio.
- Planifica de manera general el proyecto y detalladamente solo la siguiente iteración.
UP Ágil busca desarrollar software de forma flexible, utilizando solo lo necesario y adaptándose a los cambios durante el proyecto.