import transiciones.*
import constantes.*
import layout.* //Incluyo todo lo necesario para mostrar las flechas el personaje y la barra de vida
import canciones.* //Las canciones ya mapeadas
import tiempo.tiempo

class Nivel {

    //Atributos relacionados con audio
    const musica
    const sonido = game.sound(musica)
    const volumen = 0.3

    const cancion
    method cancion() = cancion

    //Para los mensajes de consola
    var tiempoInicioCancion = 0
    method tiempoInicioCancion() = tiempoInicioCancion


    method iniciar(){

        //Monto el layout
        layout.iniciar(self)

        //Paso una referencia propia a la cancion para que mande mensaje cuando termine
        cancion.nivel(self)

        //Reproduzco la cancion y empiezo los ticks
        self.iniciarCancion()

    }

    method iniciarCancion(){

        //Reproduzco el audio
        sonido.volume(volumen)
        sonido.play()

        //Defino cuando empieza a sonar la cancion
        tiempoInicioCancion = tiempo.currentTime()

        //Le indico al objeto cancion el tiempo de inicio real de la cancion para que las notas calculen su posicion
        cancion.setearTiempoDeInicio(tiempo.currentTime())

        //Empiezo los ticks
        game.onTick(ticks, "Tocar Cancion", {cancion.actualizar()})
    }

    method terminarYMostrar(pantalla){
        
        self.terminar()

        pantalla.mostrar()
    }

    method terminar(){

        //Detengo el audio

        sonido.stop()

        //Dejo de tocar la cancion

        game.removeTickEvent("Tocar Cancion")

        //Elimino el layout

        layout.borrar()

        //Elimino cualquier nota activa de la cancion y su lista de acordes

        cancion.borrar()

        
    }

}


//=============== CREACION DE NIVELES ===============//

object nuevoNivel{

    method crearNivel1(){
        
        return new Nivel (
    
        //Atributos relacionados con audio
        musica="Musica/nivel_1.mp3", 
        volumen=0.3,

        //Atributos relacionados con el sistema de notas
        cancion = creadorDeCanciones.crearCancionNivel1()
        )
    }

    method crearNivel2(){

        return new Nivel (
            musica="Musica/nivel_2.mp3",
            volumen=0.2,

            cancion= creadorDeCanciones.crearCancionNivel2()
        )
    }

    method crearNivel3(){

        return new Nivel (

        musica="Musica/nivel_3.mp3",
        volumen=0.3,

        cancion= creadorDeCanciones.crearCancionNivel3()
        )

    }

    method crearNivePrueba(){

        return new Nivel (
            musica="Musica/nivel_3.mp3",
            volumen=0.2,

            cancion= creadorDeCanciones.crearCancionNivel2()
        )
    }

}

