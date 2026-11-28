import src.transiciones.*

import sistemaDeNotas.*
import constantes.*
import puntaje.*
import tiempo.tiempo
import animacion.*
object layout{

    method iniciar(nivel){

        //Fondo
        self.layoutFondo()

        //Flechas
        self.layoutFlechas(nivel)

        //Personaje
        self.layoutPersonaje()

        //Barra de vida
        self.layoutBarraDeVida(nivel)

        //Puntaje y Combos
        self.layoutPuntajeYCombos()

    }

    method layoutFondo(){

        game.addVisual(fondoNivel)

    }

    method layoutFlechas(nivel){

        //Agrego las flechas
        game.addVisual(flechaDerecha)
        game.addVisual(flechaArriba)
        game.addVisual(flechaAbajo)
        game.addVisual(flechaIzquierda)

        //Cuando apreto una tecla se ilumina e intenta tocar una nota del nivel
        //Cuando la suelto se apaga e intenta soltar una nota del nivel

        keyboard.left().onPressDo({flechaIzquierda.prender() flechaIzquierda.tocarNotaDe(nivel)})
        keyboard.left().onReleaseDo({flechaIzquierda.apagar() flechaIzquierda.soltarNotaDe(nivel)})

        keyboard.up().onPressDo({flechaArriba.prender() flechaArriba.tocarNotaDe(nivel)})
        keyboard.up().onReleaseDo({flechaArriba.apagar() flechaArriba.soltarNotaDe(nivel)})

        keyboard.down().onPressDo({flechaAbajo.prender() flechaAbajo.tocarNotaDe(nivel)})
        keyboard.down().onReleaseDo({flechaAbajo.apagar()  flechaAbajo.soltarNotaDe(nivel)})

        keyboard.right().onPressDo({flechaDerecha.prender() flechaDerecha.tocarNotaDe(nivel)})
        keyboard.right().onReleaseDo({flechaDerecha.apagar()  flechaDerecha.soltarNotaDe(nivel)})

    }

    method layoutPersonaje(){

        game.addVisual(personaje)

        keyboard.left().onPressDo({personaje.izquierda()})
        keyboard.left().onReleaseDo({personaje.idle()})

        keyboard.up().onPressDo({personaje.arriba()})
        keyboard.up().onReleaseDo({personaje.idle()})

        keyboard.down().onPressDo({personaje.abajo()})
        keyboard.down().onReleaseDo({personaje.idle()})

        keyboard.right().onPressDo({personaje.derecha()})
        keyboard.right().onReleaseDo({personaje.idle()})

    }

    method layoutPuntajeYCombos(){
        contadorPuntaje.iniciar()
        contadorCombo.iniciar()
    }

    method layoutBarraDeVida(nivel){

        contadorVidas.iniciar(nivel)
    }

    method borrar(){

        //Saco el fondo
        game.removeVisual(fondoNivel)

        //Saco todos los keybinds

        keyboard.left().clean()
        keyboard.up().clean()
        keyboard.down().clean()
        keyboard.right().clean()

        //Saco las flechas, el personaje, el contador de puntos, el de combos y la barra de vida

        game.removeVisual(flechaDerecha)
        game.removeVisual(flechaArriba)
        game.removeVisual(flechaAbajo)
        game.removeVisual(flechaIzquierda)

        game.removeVisual(personaje)

        game.removeVisual(contadorVidas)

        contadorCombo.borrar()

        contadorPuntaje.borrarPuntaje()

        
    }
}

//=============== FONDO ===============//

object fondoNivel {

    var imagen = "Fondos/Fondo1.gif"

    method image() = imagen

    method position()=game.at(0,0)

    method fondoPorAlcanzarCombo(){
        imagen = "Fondos/Fondo2.gif"
    }

    method fondoPorRomperCombo(){
        imagen = "Fondos/Fondo1.gif"

    }
}

//=============== BOTONES DE FLECHAS ===============//

class Flecha {

    const direccion

    const prendida
    method prender(){
        imagen = prendida
    }

    const apagada
    method apagar(){
        imagen = apagada
    }

    var imagen = apagada
    method image()=imagen

    method position()=game.at(direccion.x(), yFlechas)

    var tiempoFuePresionada = 0
    var tiempoFueSoltada = 0

    method acordesEnRango(cancion){

        //Pido los acordes ACTIVOS de la cancion

        const acordesActivos =cancion.acordes().subList(0, maxAcordesEnPantalla)

        //Los filtro para obtener solo los que tengan notas en el rango de la flecha presionada

        const acordesEnRango = acordesActivos.filter{unAcorde => unAcorde.tieneNotaEnRangoFlecha(self)}

        return acordesEnRango

    }

    method ultimoAcorde(acordes){

        acordes.sortBy{acorde1, acorde2 => acorde1.altura() > acorde2.altura()}

        return acordes.get(0)

    }

    method tocarNotaDe(nivel){
        
        tiempoFuePresionada = tiempo.currentTime()

        const acordesEnRango = self.acordesEnRango(nivel.cancion())


        if (acordesEnRango.isEmpty()){

            //Si no habia, pierde vida por presionar cuando no habia acordes

            contadorVidas.perderVida()

            //Ademas muestra la animacion de error
            
            anim_puntaje_mal.reproducir()


        } else {

            //Si habia acordes
            //Cambia el estado del ultimo acorde, el mas cercano al final de la pantalla
            self.ultimoAcorde(acordesEnRango).presionarNotaXDir(self)
        }

    }

    method soltarNotaDe(nivel){
        
        tiempoFueSoltada = tiempo.currentTime()

        const acordesEnRango = self.acordesEnRango(nivel.cancion())

        //Si no habia, no pasa nada, pero si habia
        if(not acordesEnRango.isEmpty()){

            //Cambia el estado del ultimo acorde, el mas cercano al final de la pantalla
            self.ultimoAcorde(acordesEnRango).soltarNotaXDir(self)

        }

        //Muestro un mensaje por consola
        if(modoEscritura)
        self.escribirCancionDe(nivel)
        
    }

    method escribirCancionDe(nivel){

        //Armo un mensaje que se meuestra en consola, equivalente al codigo que esta en canciones.wlk

        const inicioMensaje = "cancion.agregarAcorde(new Acorde(notas=#{nuevaNota."

        var longitud

        const tiempoLlegadaRelativo = tiempoFuePresionada - nivel.tiempoInicioCancion()

        const duracion = tiempoFueSoltada - tiempoFuePresionada

        if (duracion < ticks){//Fue una nota normal
            
            longitud = "()}),"

        }else{//Fue una nota larga

            longitud = ["Larga(", duracion.toString(), ")}),"].join("")

        }


        const mensajeCompleto = [inicioMensaje, direccion.toString(), longitud, tiempoLlegadaRelativo, ")"].join("")

        console.println(mensajeCompleto)
    }


}

object nuevaFlecha {
    
    method izquierda()= new Flecha(direccion=izquierda, apagada="Botones/Flecha_Izquierda_Apagada.png", prendida="Botones/Flecha_Izquierda.png")
    method arriba()= new Flecha(direccion=arriba, apagada="Botones/Flecha_Arriba_Apagada.png", prendida="Botones/Flecha_Arriba.png")
    method abajo()= new Flecha(direccion=abajo, apagada="Botones/Flecha_Abajo_Apagada.png", prendida="Botones/Flecha_Abajo.png")
    method derecha()= new Flecha(direccion=derecha, apagada="Botones/Flecha_Derecha_Apagada.png", prendida="Botones/Flecha_Derecha.png")

}

const flechaIzquierda = nuevaFlecha.izquierda()
const flechaDerecha = nuevaFlecha.derecha()
const flechaArriba = nuevaFlecha.arriba()
const flechaAbajo = nuevaFlecha.abajo()


//=============== BARRA DE VIDA ===============//

object contadorVidas{

    var cantVidas=5

    var nivel = null //Lo necesita para mandar el mensaje de game over por quedarse sin vidas

    method position()=game.at(xBarraDeVida, yBarraDeVida)

    method iniciar(unNivel){

        nivel = unNivel

        cantVidas=5

        game.addVisual(self)
    }

    method perderVida(){
        if (invencible.negate()){
            cantVidas = (cantVidas - 1).max(0)
        }

        //Si pierdo vida es porque falle una nota (aprete mal o se me paso), entonces se rompe el combo
        contadorCombo.romperCombo()

        //Ademas, si me quede sin vidas, termino el nivel por Game Over
        if (cantVidas==0){
            nivel.terminarYMostrar(pantallaGameOver)
        }
    }

    method ganarVida(){

        if(cantVidas < 5){

            cantVidas = cantVidas + 1

            //Mostrar animacion

            anim_suma_vida.reproducir()
        }
    }

    method image() = "Barra_De_Vida/Barra_"+cantVidas.toString()+'_Vidas.png'

}

//=============== PERSONAJE ===============//

object personaje{ //Hacer que cada frame tenga una imagen mas impactante (Tmb puede ser un gif)

    method position()= game.at(xPersonaje, yPersonaje)

    var imagen = "Personaje/Personaje.png"

    method image() = imagen

    method izquierda(){

        imagen = "Personaje/Personaje_Izquierda.png"
    }

    method arriba(){

        imagen = "Personaje/Personaje_Arriba.png"
    }

    method abajo(){

        imagen = "Personaje/Personaje_Abajo.png"
    }

    method derecha(){

        imagen = "Personaje/Personaje_Derecha.png"
    }

    method idle(){
        imagen = "Personaje/Personaje.png"
    }

}