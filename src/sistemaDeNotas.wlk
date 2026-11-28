import src.transiciones.*
import src.puntaje.*
import constantes.*
import layout.contadorVidas
import tiempo.tiempo
import animacion.*

//=============== CLASES CANCION, ACORDE Y NOTA ===============//

//Una canción es una LISTA de ACORDES

class Cancion {

    var termino = false
    method termino()=termino

    const acordesRestantes = []
    method acordes() = acordesRestantes.copy()

    //Debe conocer el nivel al que pertenece para indicarle cuando termina la cancion
    var nivel = null
    
    //Creación de canciones
    var velocidad //La rapidez con la que llegan a la posicion final
    method cambiarVelocidad(nuevaVelocidad){
        velocidad = nuevaVelocidad
    }

    method agregarAcorde(nuevoAcorde, tiempoLlegada){

        //Le debo indicar a las notas del acorde cual es su tiempo de llegada relativo al inicio de la cancion cuando la creo y su velocidad

        nuevoAcorde.notas().forEach{unaNota => unaNota.inicializar(tiempoLlegada, velocidad)}

        //Luego agrego el acorde y le paso una referencia propia para que indique cuando salen de pantalla

        acordesRestantes.add(nuevoAcorde)

        nuevoAcorde.cancion(self)

    }

    // Carga de canción
    method nivel(unNivel){
        nivel = unNivel
    }

    method setearTiempoDeInicio(tiempoInicioDeCancion){

        //Antes de empezar el audio, le debo indicar a las notas de todos los acordes cual es el tiempo de inicio de la cancion, para que calculen su posicion en base a el
        acordesRestantes.forEach{
            unAcorde => unAcorde.notas().forEach{ unaNota => unaNota.setearTiempoDeInicio(tiempoInicioDeCancion)}
        }

    }

    //Se actualizan sus acordes en cada tick
    method actualizar(){

        //Quedan acordes por tocar?

        if (not acordesRestantes.isEmpty()){

            //Tomo los primeros N y los actualizo

            const acordesActivos = acordesRestantes.subList(0, maxAcordesEnPantalla - 1)

            acordesActivos.forEach{unAcorde => unAcorde.actualizar()}

        } else {

            nivel.terminarYMostrar(pantallaFinDeNivel)

        }

    }

    method eliminarAcorde(unAcorde){

        acordesRestantes.remove(unAcorde)

        //No se toma en cuenta en el proximo tick

    }

    //Para el fin del nivel

    method borrar(){
        
        termino = true//Para evitar que se sigan actualizando los acordes

        //Elimino los visuals de los acordes activos (no todos tienen visuals solo los primeros N)

        //Tomo los acordes activos
        
        const acordesActivos = acordesRestantes.subList(0, maxAcordesEnPantalla)

        //Para cada nota pregunto si esta en pantalla, de ser así, la elimino
        acordesActivos.forEach{unAcorde =>
                
            unAcorde.notas().forEach{unaNota =>

                if (game.hasVisual(unaNota)){
                    game.removeVisual(unaNota)
                }

            }        
        }

        //Luego elimino la lista de acordes en su totalidad
        acordesRestantes.clear()
    }


}

//Un ACORDE es un SET de 4 NOTAS (o menos)
class Acorde {

    const notas = #{} //Es un SET, ya que las notas de una acorde NO tiene ORDEN (se tocan a la vez) y ademas NO se REPITEN
    method notas() = notas.copy()
    
    //Debe conocer la cancion a la que pertenece para indicarle cuando salio de la pantalla
    var cancion = null
    method cancion(unaCancion) {
        cancion = unaCancion
    }


    method actualizar(){

        if (not cancion.termino()){//Siempre que no haya terminado

            //Se deberá actualizar la imagen de cada flecha que lo compone
            notas.forEach{unaNota => unaNota.actualizar()}
            
            //Si todas salieron de la pantalla significa que el acorde ya no esta activo
            if (notas.all{ unaNota => unaNota.altura() > game.height()}){
                
                cancion.eliminarAcorde(self)
            }
        }
        
    }

    method tieneNotaEnRangoFlecha(flecha) {
        return notas.any{   
                unaNota => 
                not unaNota.fuePresionada() &&
                unaNota.altura().between(inicioZonaDeNotas, finZonaDeNotas) &&
                unaNota.position().x() == flecha.position().x() 
            }
                
    }            
    
    method presionarNotaXDir(flecha){

        notas.forEach{
            unaNota => if(unaNota.position().x() == flecha.position().x()) unaNota.presionar()
        }
    }

    method soltarNotaXDir(flecha){
        notas.forEach{
            unaNota => if(unaNota.position().x() == flecha.position().x()) unaNota.soltar()
        }
    }

    method altura(){
        //La altura de un acorde es la altura de alguna de sus notas
        //Me permite saber si un acorde esta por encima de otro

        return notas.min{unaNota => unaNota.altura()}.altura()

    }
}

//Las NOTAS son ELEMENTOS VISUALES con una imagen y una posicion que se actualizan en cada tick. Cuando salen de pantalla se borran solas
class Nota {

    const direccion

    //Atributos para el calculo de su imagen

    var imagen = direccion.imagenNotaCorta()

    //Atributos para el calculo de su posicion

    var tiempoLlegada = 0 //Es relativo al inicio de la cancion

    var tiempoLlegadaReal = 0 //Lo calculo cuando me pasan el tiempo de inicio de la cancion 

    var tiempoInicioCancion = 0

    var velocidad = 1

    //Atributos de estado

    var fuePresionada = false

    var enPantalla = false // Esto es mejor que game.hasVisual(self), quizás es menos declarativo pero no hay que recorrer toda la lista de visuales por tick

    //Metodo principal
    
    method actualizar() {

        //Es solo la imagen la posicion la calcula sola

        //Si aun no salio de pantalla y todavia no la agregue, la agrego (Antes verifico que no la hay presionado para no agregarla 2 veces)
        if(self.altura().between(-15, finZonaDeNotas) and enPantalla.negate()){

            if(not fuePresionada){
                game.addVisual(self)
                enPantalla = true
            }
        
        }else if(enPantalla and self.altura() > finZonaDeNotas){//Pero si sigue en pantalla y excedio en limite de altura, la borro

            game.removeVisual(self)
            enPantalla = false
            //Ademas, si no fue presionada cuando salio de la pantalla, le bajo una vida

            if(not fuePresionada){
                contadorVidas.perderVida()
            }

        }
      
    }

    //Imagen y posicion

    method image()=imagen

    method position() = game.at(direccion.x(), self.nuevaAltura())

    method nuevaAltura() {

        const nuevaAltura = self.alturaMaxima() + velocidad * ((tiempo.currentTime() - tiempoLlegadaReal)/ticks)
        
        return nuevaAltura

    }

    method alturaMaxima() = direccion.yMaximo()

    method altura() = self.position().y() //Necesito este metodo porque la altura de las notas largas es distinta a las de las normales

    //Estado

    method fuePresionada() = fuePresionada

    method presionar(){

        //Cuando la presionan actualizo su estado, la saco de la pantalla una sola vez y le sumo los puntos segun su presicion

        game.removeVisual(self)
        enPantalla = false
        fuePresionada = true

        self.sumarPuntosPorPresionar()

    }

    method sumarPuntosPorPresionar(){

        //Se acreditan los puntos correspondientes segun la precision con la que se presiono

        const precision = (self.altura() - direccion.yMaximo()).abs()

        //Si fue preciso, sigo el combo, sino, se rompe

        if(precision < errorMaximo){

            contadorCombo.seguirCombo()

            anim_puntaje_perfecto.reproducir()
            
        }else {

            contadorCombo.romperCombo()

            anim_puntaje_maso.reproducir()

        }

        contadorPuntaje.sumarPuntos(puntosPorPresionar, precision)


    }


    method soltar(){} //Firma de un metodo para las notas largas

    //Creacion de cancion

    method inicializar(tiempo, velocidadCancion){ 
        
        tiempoLlegada=tiempo
        
        velocidad = velocidadCancion
    
    }

    //Inicio de cancion

    method setearTiempoDeInicio(tiempo){

        tiempoInicioCancion=tiempo

        tiempoLlegadaReal = tiempoInicioCancion + tiempoLlegada

    }


    
}


class NotaLarga inherits Nota{

    //Atributos de estado

    const duracion

    var partesRestantes = 0

    var termino = false

    var laToco = false

    //Metodo principal

    override method actualizar(){

        //La dejo de actualizar cuando finaliza (porque elimino el visual)


        if (not termino){

            //Si no agregue el visual

            if(not enPantalla){

                //Solo lo agrego si no salio de pantalla

                if (self.altura().between(0, finZonaDeNotas)){

                    game.addVisual(self) 

                    enPantalla = true               
                }

            } else {

                //Si esta en la zona de notas y el jugador la toco

                if(self.altura().between(0, finZonaDeNotas) and laToco){

                    self.consumirNota()//Se actualiza la imagen y suma puntos por presionar

                } else if (self.altura() > finZonaDeNotas){ //Si excedio el limite de altura, la saco

                    if (not fuePresionada){
                                    
                        contadorVidas.perderVida()
                    }

                    self.terminar()
                }
            }

        }
        
    }


    //Imagen y posicion

    override method image(){
        
        const rutaCompleta = direccion.inicioImagenNotaLarga() + partesRestantes

        return rutaCompleta + ".png"
    }

    override method nuevaAltura(){


        var nuevaAltura = super()//El calculo de la altura actual original


        //La altura solo cambia una vez que llega a la altura maxima y el jugador la toca, se queda alli hasta que termine

        if(tiempo.currentTime() >= tiempoLlegadaReal and laToco and not termino){

            nuevaAltura = self.alturaMaxima()

        }

        return nuevaAltura

    }

    override method alturaMaxima() = direccion.yMaximoNotaLarga()

    override method altura() = self.position().y() + variacionAltura //Los sprites de las notas largas son mas largos que los de las normales, esto es para que cuando consulten su altura coincida con la de la cabeza de la nota


    //Estado

    //Una nota larga termina cuando consumieron todas sus partes o la soltaron
    //Cuando termina la saco de pantalla y actualizo su estado

    method terminar(){

        game.removeVisual(self)

        enPantalla = false
        
        termino = true

    }

    //Cuando el jugador mantiene presionada la nota larga esta se consume, cuando se queda sin partes se termina, sino, cambia la imagen
    method consumirNota(){

        partesRestantes = partesRestantes - 1

        self.sumarPuntosPorMantener()

        if (partesRestantes == 0){
                        
            self.terminar()
                        
        }

    }

    method sumarPuntosPorMantener(){

        //No toma en cuenta la precision, ademas se suman menos puntos y no afecta al combo

        contadorPuntaje.sumarPuntos(puntosPorMantener, errorMaximo)
    }

    override method presionar(){

        laToco = true
        
        //Ademas le sumo puntos segun su precision al presionar la cabeza de la nota

        self.sumarPuntosPorPresionar()

    }

    override method soltar(){

        self.terminar()

    }


    //Creacion de cancion

    override method inicializar(tiempo, velocidadCancion){ 

        super(tiempo, velocidadCancion)//Seteo los tiempos necesarios para el calculo de posicion

        //Indico la cantidad de partes que tendra segun su duracion
        //Puede tener entre 1 y 10 partes

        partesRestantes = duracion.div(ticks).max(1).min(10)
    
    }

    method partes() = partesRestantes


}



object nuevaNota {

    //Notas simples
    method izquierda() = new Nota (direccion = izquierda)
    method arriba() = new Nota (direccion = arriba)
    method abajo() = new Nota (direccion = abajo)
    method derecha() = new Nota (direccion = derecha)

    //Notas largas
    method izquierdaLarga(duracion) = new NotaLarga (duracion=duracion, direccion = izquierda)
    method arribaLarga(duracion) = new NotaLarga (duracion=duracion, direccion = arriba)
    method abajoLarga(duracion) = new NotaLarga (duracion=duracion, direccion = abajo)
    method derechaLarga(duracion) = new NotaLarga (duracion=duracion, direccion = derecha)
  
}





