#set page(paper: "a4", margin: 2cm)
#set text(font: "New Computer Modern", size: 11pt)

#set par(justify: true)


== The unified process

El analisis de requerimientos y ADOO necesitan ser presentados en el contexto de un proceso de desarrollo, en este caso se utiliza el *Unified Process*

*Unified Process* es un marco de trabajo para el desarrollo de software, tiene como caracteristicas:

*Iterativo e incremental*: El desarrollo se divide en ciclos repetitivos (iteraciones) que producen versiones funcionales del software, permitiendo la adaptación a cambios y la reducción temprana de riesgos. 

*Dirigido por casos de uso*: Se utilizan para capturar los requisitos funcionales y guiar el diseño, asegurando que el sistema satisfaga las necesidades del usuario. 

*Centrado en la arquitectura*: Se establece una línea base de arquitectura sólida desde fases tempranas (especialmente en la fase de Elaboración) para gestionar la complejidad y garantizar la calidad. 

*Enfoque en la gestión de riesgos*: Prioriza la identificación y resolución de los riesgos más críticos al inicio del ciclo de vida del proyecto. 

*Uso de UML*: Emplea el Lenguaje Unificado de Modelado como estándar para la representación visual, documentación y especificación del sistema.

*Extensible y adaptable*: No es un proceso rígido, sino un marco que se puede personalizar según las necesidades específicas de la organización, el tamaño del proyecto y la complejidad del sistema.

#figure(
  align(center)[
    #image("imagenes/caracteristicas_unified_process.png", width: 75%)
  ],
  caption: [caracteristicas del unified process],
)

Este documento intenta enseñar los siguientes puntos.

#figure(
  align(center)[
    #image("imagenes/habilidades_lineamientos.png", width: 75%)
  ],
  caption: [temas y habilidades previstas],
)

#pagebreak()

== ¿Qué es análisis y diseño?

El *análisis* enfatiza una investigación del problema y los requerimientos en lugar de una solución.

Pero la palabra análisis es muy amplia asi que conviene mejor enfatizar mas en lo que se analiza, *análisis de requerimientos* es una investigación de requerimientos y *análisis de objetos*, una investigación de los objetos del dominio.

*Diseño* enfatiza una solución conceptual que satisfaga los requerimientos, en lugar de su implementación.

#v(0.5em)

== ¿Que es analisis y diseño orientado a objetos?

*Analisis orientado o objetos* trata de encontrar y describir los objetos o conceptos en el dominio del problema. Por ejemplo en un sistema de información de una libreria, algunos conceptos incluyen libro, libreria, etc. (Objetos no desde el punto de vista de software, si no objetos en general)

*Diseño orientado a objetos* define objetos de software y como colaboran entre ellos para cumplir con los requerimientos.

Finalmente en implementación o programacion orientada a objetos, los objetos diseñados son implementados.

#v(0.5em)

== Ejemplo de analisis y diseño basico

Antes de ver todos los detalles del analisis y diseño orientado a objetos se presenta un ejemplo sencillo y resumido de como se realiza el analisis y diseño.

“«Juego de dados» en el que un jugador lanza dos dados. Si la suma es siete, gana; de lo contrario, pierde.”

*Definiendo casos de uso*

El análisis de requisitos puede incluir una descripción de los procesos del dominio relacionados; estos pueden escribirse como casos de uso.

#figure(
  align(center)[
    #image("imagenes/proceso_analisis_diseño_uno.png", width: 75%)
  ],
)

Casos de uso no son un artefactos orientado a objetos son simplemente historias escritas, sin embargo son una herramienta popular en analisis de requerimientos y son una parte importante del unified process.

Ejemplo de caso de uso: Un jugador toma los dados y los lanza. Si la suma de los valores de las caras de los dados es siete, gana; de lo contrario, pierde.

*Definiendo modelo de dominio*

Analisis orientado a objetos esta relacionado con crear una descripcion de dominio desde la perspectiva de clasificacion por objetos, una descomposicion de el dominio involucra la identificación de conceptos, atributos y asociaciones que son importantes. El resultado puede ser expresado en un modelo de dominio el cual es ilustrado en un digrama.

#figure(
  align(center)[
    #image("imagenes/proceso_analisis_diseño_dos.png", width: 75%)
  ],
)

#figure(
  align(center)[
    #image("imagenes/diagrama_modelo_dominio.png", width: 75%)
  ],
  caption: [Modelo de dominio del juego del dado],
)

Este modelo ilustra los conceptos de Player, Dice y DiceGame con sus asociaciones y atributos.

Algo importantes de mencionar es que el modelo de dominio no es una descripcion de objetos de software, si no una visualizacion de conceptos del dominio del mundo real.

*Definiendo diagramas de interación*

Diseño orientado a objetos esta relacionado con definir objetos de software y sus colaboraciones. Una notacion comun para ilustrar esas colaboraciones es el *diagrama de interación*. Muestra el flujo de mensajes entre objetos de software y la invocacion de metodos.

#figure(
  align(center)[
    #image("imagenes/proceso_analisis_diseño_tres.png", width: 75%)
  ],
)

#figure(
  align(center)[
    #image("imagenes/diagrama_interacion.png", width: 75%)
  ],
  caption: [Ilustra el paso esencial de jugar, mediante el envío de mensajes a instancias de las clases DiceGame y Die],
)

El diagrama de interación ilustra los mensajes entre objetos de software.

Algo a notar es que aunque en la vida real el jugador es el que lanza el dado, en el diseño de software DiceGame es quien lo hace(es decir, encia mensajes a Die). Porque el diseño de objetos de software toman insipiracion del mundo real, pero no son modelos directos o simulaciones del mundo real.

*Definiendo diseño de diagramas de clase*

En adicion a la vista dinamica de colaboracion de objetos vista en el diagrama de interación, es util crear una vista estatica de la definicion de clases con un diagrama de clases. Este ulstra los atributos y metodos de la clase

#figure(
  align(center)[
    #image("imagenes/proceso_analisis_diseño_cuatro.png", width: 75%)
  ],
)

Por ejemplo, en el juego de dados, una inspección del diagrama de interacción conduce al diagrama de clases. Dado que se envía un mensaje play a un objeto DiceGame, la clase DiceGame requiere un método play, mientras que la clase Die requiere un método roll y un método getFaceValue.

#figure(
  align(center)[
    #image("imagenes/diagrama_clases.png", width: 75%)
  ],
  caption: [diagrama de clases]
)