import constantes.*
const posicion_puntaje = game.at(xPuntaje,yPuntaje)
const posicion_suma_vida = game.at(xBarraDeVida + 30, yBarraDeVida + 10)
class Animacion{

    const nombre

    var fps = 20 // FPS que elegimos en pixelorama. Se traduce a tick
    const tick = 1000/fps

    const frames
    const cantidadFrames = frames.size()

    const fallback = "Puntaje/fallback.png" // Imagen a la cual va cuando visible es false. Esto nos sirve para evitar tener que añadir y remover el objeto muchas veces, lo cual nos da problemas de rendimiento.
    
    var index = 0 // Frame actual

    var finalizado = false
    var visible = false
    var enJuego = false // Si ya fue añadido al juego

    var tiempoInicio = 0
    var property position = game.center()
    
    method image(){

        if(visible and enJuego){
            index= ((io.currentTime() - tiempoInicio).abs()/tick).max(0).min(cantidadFrames-1)
            if (index>=cantidadFrames-1){
                self.finalizado(true)
            }
            return frames.get(index)
        }else{
            return fallback
        }

    }


    method reproducir(){
        index = 0
        tiempoInicio = io.currentTime()
        self.visible(true)
    }


    method detenerse(){ //Se puede reanudar con reanudar (este método no cambia el index)
        game.removeTickEvent(nombre)
        self.visible(false)
    }

    method visible() = visible

    method visible(estado){
        if (estado and not enJuego){
            game.addVisual(self)
            enJuego = true
        }else if(estado and not visible){
            finalizado = false
            visible = true
        }
        visible = estado
    }

    method finalizado() = finalizado
    method finalizado(estado){
        if (estado){
            game.removeTickEvent(nombre)
            self.visible(false)
        }
    }
   

}


object anim_puntaje_perfecto inherits Animacion 
(
    nombre="anim_perfecto",
    position = posicion_puntaje,
    fps=24,
    frames = ["Puntaje/Perfect/01.png", "Puntaje/Perfect/02.png", "Puntaje/Perfect/03.png", "Puntaje/Perfect/04.png", "Puntaje/Perfect/05.png", "Puntaje/Perfect/06.png", "Puntaje/Perfect/07.png", "Puntaje/Perfect/08.png", "Puntaje/Perfect/09.png", "Puntaje/Perfect/10.png", "Puntaje/Perfect/11.png", "Puntaje/Perfect/12.png", "Puntaje/Perfect/13.png", "Puntaje/Perfect/14.png", "Puntaje/Perfect/15.png", "Puntaje/Perfect/16.png", "Puntaje/Perfect/17.png"]

){

    override method reproducir(){

        super()

        //Ademas de lo que hace el metodo original se encarga de pausar el resto de animaciones que puedan estar en curso
        
        anim_puntaje_maso.detenerse()
        anim_puntaje_mal.detenerse()
    }

}

object anim_puntaje_maso inherits Animacion 
(
    nombre="anim_maso",
    position = posicion_puntaje,
    fps=24,
    frames = ["Puntaje/Maso/01.png", "Puntaje/Maso/02.png", "Puntaje/Maso/03.png", "Puntaje/Maso/04.png", "Puntaje/Maso/05.png", "Puntaje/Maso/06.png", "Puntaje/Maso/07.png", "Puntaje/Maso/08.png", "Puntaje/Maso/09.png", "Puntaje/Maso/10.png", "Puntaje/Maso/11.png"]
){

    override method reproducir(){

        super()

        //Ademas de lo que hace el metodo original se encarga de pausar el resto de animaciones que puedan estar en curso
        
        anim_puntaje_perfecto.detenerse()
        anim_puntaje_mal.detenerse()
    }

}

object anim_puntaje_mal inherits Animacion 
(
    nombre="anim_mal",
    position = posicion_puntaje,
    fps=24,
    frames = ["Puntaje/Mal/01.png", "Puntaje/Mal/02.png", "Puntaje/Mal/03.png", "Puntaje/Mal/04.png", "Puntaje/Mal/05.png", "Puntaje/Mal/06.png", "Puntaje/Mal/07.png", "Puntaje/Mal/08.png", "Puntaje/Mal/09.png", "Puntaje/Mal/10.png", "Puntaje/Mal/11.png"]
){

    override method reproducir(){

        super()

        //Ademas de lo que hace el metodo original se encarga de pausar el resto de animaciones que puedan estar en curso
        
        anim_puntaje_perfecto.detenerse()
        anim_puntaje_maso.detenerse()
    }

}

const anim_suma_vida = new Animacion(

    nombre="anim_suma_vida",
    position = posicion_suma_vida,
    fps=24,
    frames = ["Barra_De_Vida/Sumar_Vida/01.png", "Barra_De_Vida/Sumar_Vida/02.png", "Barra_De_Vida/Sumar_Vida/03.png", "Barra_De_Vida/Sumar_Vida/04.png", "Barra_De_Vida/Sumar_Vida/05.png", "Barra_De_Vida/Sumar_Vida/06.png", "Barra_De_Vida/Sumar_Vida/07.png", "Barra_De_Vida/Sumar_Vida/08.png", "Barra_De_Vida/Sumar_Vida/09.png", "Barra_De_Vida/Sumar_Vida/10.png", "Barra_De_Vida/Sumar_Vida/11.png"]

)