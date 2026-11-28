import src.puntaje.*
import src.menu.*
import src.niveles.*


class PantallaTransicion {

    const fondo

    method image() = fondo
    method position() = game.at(0,0)

    method mostrar(){ 

        game.addVisual(self)

        keyboard.enter().onPressDo({self.volverAlMenu()})
    }

    method volverAlMenu(){

        game.removeVisual(self)

        keyboard.enter().clean()
        
        menuInicial.inicializarMenu()
    }

}


object pantallaGameOver inherits PantallaTransicion(fondo="Fondos/Game_Over.png"){}

//Falta que la pantalla de fin de nivel muestre el puntaje
object pantallaFinDeNivel inherits PantallaTransicion(fondo="Fondos/Fin_De_Nivel.png"){

    override method mostrar(){

        super()

        contadorPuntaje.mostrarPuntajeAlFinalDelNivel()
    }

    override method volverAlMenu(){

        contadorPuntaje.borrarPuntaje()

        super()
    }
}


