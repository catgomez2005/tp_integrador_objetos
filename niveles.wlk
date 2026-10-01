import canciones.*

class Nivel {

    const cancion = []

    const fondo

    const tiempoEntreFlechas=100 //El tiempo en milisegundos entre ticks

    //const dificultad
    /*
        Para futuras entregas, podriamos hacer que 
        la tolerancia a fallos sea menor
    */

    method iniciar(){

        self.layout()

        game.onTick(tiempoEntreFlechas, "Tocar Cancion", {cancion.tocarSiguiente()})

    }

    method layout(){

        //Fondo
        game.boardGround(fondo)

        //Flechas
        self.layoutFlechas()

        //Personaje
        //self.layoutPersonaje()

        //Barra de vida
        //self.layoutBarraDeVida()

    }

    method layoutFlechas(){
        //Agrego las flechas
        game.addVisual(flechaDerecha)
        game.addVisual(flechaArriba)
        game.addVisual(flechaAbajo)
        game.addVisual(flechaIzquierda)


        //Feedback visual de las flechas

        keyboard.left().whilePressedDo({flechaIzquierda.prender()}, 100)
        keyboard.left().onReleaseDo({flechaIzquierda.apagar()})

        keyboard.up().whilePressedDo({flechaArriba.prender()}, 100)
        keyboard.up().onReleaseDo({flechaArriba.apagar()})

        keyboard.down().whilePressedDo({flechaAbajo.prender()}, 100)
        keyboard.down().onReleaseDo({flechaAbajo.apagar()})

        keyboard.right().whilePressedDo({flechaDerecha.prender()}, 100)
        keyboard.right().onReleaseDo({flechaDerecha.apagar()})
    }


}


//=============== CREACION DE NIVELES ===============//

const nivel1 = new Nivel (cancion = cancionNivel1, fondo="Fondo_Nivel_1.png", tiempoEntreFlechas=100)


//Botones de flechas
object flechaIzquierda {

    var imagen = "Flecha_Izquierda_Apagada.png"

	method image()=imagen

	method position()=game.at(xFlechaIzquierda,yFlechas)

    method prender(){
        imagen="Flecha_Izquierda.png"
    }

    method apagar(){
        imagen = "Flecha_Izquierda_Apagada.png"
    }

}

object flechaArriba {

	
    var imagen = "Flecha_Arriba_Apagada.png"

	method image()=imagen

	method position()=game.at(xFlechaArriba, yFlechas)

    method prender(){
        imagen="Flecha_Arriba.png"
    }

    method apagar(){
        imagen = "Flecha_Arriba_Apagada.png"
    }

}

object flechaAbajo {

	var imagen = "Flecha_Abajo_Apagada.png"

	method image()=imagen

	method position()=game.at(xFlechaAbajo, yFlechas)

    method prender(){
        imagen="Flecha_Abajo.png"
    }

    method apagar(){
        imagen = "Flecha_Abajo_Apagada.png"
    }

}

object flechaDerecha {

	var imagen = "Flecha_Derecha_Apagada.png"

	method image()=imagen

	method position()=game.at(xFlechaDerecha, yFlechas)

    method prender(){
        imagen= "Flecha_Derecha.png"
    }

    method apagar(){
        imagen = "Flecha_Derecha_Apagada.png"
    }

}