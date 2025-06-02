# PTY-3--Funda - Serpientes y Escaleras

## Descripción del Proyecto
Implementación del juego "Serpientes y Escaleras" en lenguaje ensamblador (ASM) utilizando Docker y wsl para su ejecución.

Características:
- Soporte para hasta 5 jugadores
- Tablero con sistema de serpientes y escaleras
- Control de turnos mediante la tecla Enter
- Visualización de resultados en terminal


## Integrantes
Derrick Aarón González Silva - 2024269932
Benjamín Adrián Jarquín Badilla - 2025076510

---

## Instrucciones de Ejecución
### Requisitos
- Docker instalado y en ejecución
- wsl instalado
- Ubuntu instalado

### Pasos:
1. Abrir la terminal e ingresar al wsl.
2. Descargar el zip desde el link de github o realizar "git clone https://github.com/Ninjaxcked/PTY-3--Funda.git" en la terminal de la maquina.
3. Ingresar mediante el terminal de la maquina a la carpeta del programa con el comando "cd PTY-3--Funda/assembly/" en el directorio donde se haya copiado o clonado el proyecto.
4. Con el docker ya en ejecución realizar el siguiente comando: ./run.sh main.asm
5. DISFRUTAR

#### Nota:
- **Nota:** El paso #2 solo es necesario la primera vez que se ejecuta el proyecto por el contrario saltarlo.

## Dificultades técnicas
- El tener que aprender un nuevo lenguaje siempre viene de muchas dificultades, el problema mas grande de este proyecto fue las verificaciones para avanzar el juego.
- La gran cantidad de validaciónes que deben hacerse para que el flujo del juego fluya de manera constante y correcta.
- El uso desmedido de almacenamiento usado por docker wsl environment que utilizaba aproximadamente 50-10 Mb por contenedor.
- Fallos varios de la maquinas utilizadas en el desarrollo del proyecto a causa de un sobrealmacenamiento.
- Eventuales fallos debido al uso del comando "wsl --shutdown" que inhabilitaba temporalmente el acceso al sub-sistema operativo.
  
## Conclusión

---

El desarrollo de este proyecto representó un reto significativo tanto a nivel técnico como conceptual, al trabajar con un lenguaje de bajo nivel como ensamblador. A pesar de las dificultades, se logró implementar exitosamente un juego funcional de **Serpientes y Escaleras**, con soporte para múltiples jugadores, visualización clara en consola y control de turnos interactivo.

 Este trabajo fortaleció nuestras habilidades en:

- Manejo de memoria y registros
- Control de flujo en ASM (jumps, loops, condiciones)
- Entrada y salida mediante funciones externas (`printf`, `scanf`, etc.)
- Uso de herramientas modernas como **Docker**, **WSL** y **Ubuntu** para ambientes controlados de ejecución

 También enfrentamos y superamos problemas reales como:

- Validación constante del estado del juego
- Optimización del uso de recursos en contenedores
- Fallos del entorno WSL y manejo de almacenamiento temporal

 Este proyecto no solo nos permitió comprender el funcionamiento del lenguaje ensamblador, sino que también evidenció la importancia de la planificación, la depuración paciente y el trabajo colaborativo en la creación de software robusto y funcional.

---

 ¡Gracias por revisar nuestro trabajo!


