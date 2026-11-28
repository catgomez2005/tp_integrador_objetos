# Grupo

Nombre: **Fans de bob esponja**

Integrantes: **Caterina Gómez, Matias Dallavia, José Enderica**

# Consigna TP Integrador

Hacer un juego aplicando los conceptos de la materia.
El TP debe:
- aplicar los conceptos que vemos durante la materia.
- tener tests para las funcionalidades que definan.
- evitar la repetición de lógica.

# Como correrlo

Con la extensión de VSCode, pararse sobre el program y correr `Run Game`

![image](https://github.com/user-attachments/assets/532b04d4-dca8-4887-aa47-a3c631b42568)

También, se puede correr desde la terminal como:
```
wollok run juego.juego --skipValidations --port 4200 -p RUTA_AL_PROYECTO
```


# Entregas

## Checkpoint 1: 05/10

Para el 05/10 debe estar subido en el repo el nombre, descripción y controles de su juego (editen este archivo en la sección **Juego** al final) y el código de lo que tengan hasta el momento.

También, se deben proponer en que van a continuar trabajando para el siguiente checkpoint.

## Checkpoint 2: 19/10

Para el 19/10 debe estar subido arreglos que se hayan pedido en el primer checkpoint y nuevos cambios.

## Entrega y corrección virtual sincrónica: 02/11

Al igual que en los tps integradores anteriores, este día se dedica a corregir los trabajos prácticos.

En esta entrega final se evaluará el uso de objetos en el tp.


# 🎵 Wollok Dance

##  Descripción

**Wollok Dance** es un videojuego en el que deberás poner a prueba tu coordinación y sentido del ritmo siguiendo una secuencia de notas que se desplazan desde la parte inferior de la pantalla hacia la superior.

El objetivo es presionar las cuatro teclas de dirección (**↑, ↓, ←, →**) cuando las notas correspondientes alcancen la zona de impacto.

- **Aciertos:** permiten sumar puntos en función de la precisión y de las notas acertadas consecutivamente.
- **Errores:** presionar una tecla sin que haya una nota correspondiente o dejar pasar una nota sin presionarla provoca la pérdida de una vida.

##  Niveles de dificultad

El juego cuenta con tres niveles de dificultad que modifican la velocidad de desplazamiento de las notas y pueden permitir o no recuperar vida en funcion de los combos mantenidos:

| Dificultad | Descripción |
|:---:|---|
| 🟢 Baja | Las notas se desplazan a menor velocidad y es posible recuperar vida con un combo de 5 notas perfectas. |
| 🟡 Media | Las notas tienen una velocidad mayor y es posible recuperar vida con un combo de 10 notas perfectas. |
| 🔴 Alta | Las notas se desplazan a la misma velocidad que el nivel medio, pero no se puede recuperar vida. |

## 🎮 Controles

### Menú principal

Utilizá las teclas **↑** y **↓** para desplazarte entre las opciones del menú. Presioná **Enter** para ejecutar la opción seleccionada.

![Menú principal](assets/readme/menu1.png "Menú principal")

![Selección de dificultad](assets/readme/menu2.png "Selección de dificultad")

### Durante la partida

Cada tecla de dirección controla la flecha correspondiente:

| Tecla | Acción |
|:---:|---|
| ⬅️ Izquierda | Presionar la flecha izquierda. |
| ⬆️ Arriba | Presionar la flecha superior. |
| ⬇️ Abajo | Presionar la flecha inferior. |
| ➡️ Derecha | Presionar la flecha derecha. |

![Presionar flechas](assets/readme/gameplay.png "Mecánica de juego")

### Notas largas

A diferencia de las notas comunes, las notas largas requieren mantener presionada la tecla correspondiente durante toda su duración.

Si soltás la tecla antes de tiempo, dejarás de obtener puntos por esa nota.

![Mantener presionada una flecha](assets/readme/tocarFlechaLarga.png "Notas largas")

![Ejecución de notas largas](assets/readme/tocarFlechasLarga2.png "Notas largas en juego")

---