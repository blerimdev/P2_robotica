#import "template.typ": *

#task(1, [Arranca en un altre terminal el node de control per teclat i mou el robot per l'entorn. Fes una o diverses voltes completes i torna al punt inicial. Que observes a RViz?])

Escriu aquí la teva resposta.

#task(2, [Atura tots els terminals, torna a arrancar els nodes i desplaça el robot contra una paret. Que observes a RViz?])

Escriu aquí la teva resposta.

#task(3, [Escriu un fitxer launchfile anomenat `lidar_odometer_launch.xml` i afegeix els remappings necessaris.])

El fitxer `launchfile` obtingut en `.xml` és el següent:

#codeblock("xml", read("assets/lidar_odometer_launch.xml"))

#task(4, [Executa la simulació del robot, el launchfile implementat i el node de control per teclat. Analitza la posició de l'odòmetre LiDAR.])

Escriu aquí la teva resposta.

#figure(
  image("image.png", width: 55%),
  caption: [Estat de `rviz2` després de fer unes voltes completes al circuit],
)
