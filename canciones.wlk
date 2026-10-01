//Valores para que encuadre con el fondo
const xFlechaIzquierda = -8
const xFlechaArriba = 8
const xFlechaAbajo = 24
const xFlechaDerecha = 40
const yFlechas=65
const distanciaEntreFlechas=5

//=============== CLASES CANCION, ACORDE Y NOTA ===============//

//Una canción es una LISTA de ACORDES

class Cancion {

    var acordes = []

    method acordes() = acordes.copy() //Para testeo

    var nroDeAcorde = 0 //Lo que uso para indexar la lista de acordes

    method agregarAcorde(nuevoAcorde){

        acordes.add(nuevoAcorde)

    }  

    method siguienteAcorde(){
        /*
            Retorna el acorde de la lista que se encuentra en la posicion indicada

            Verifica no haber superado el tamaño de la cancion, si la supera solo devuelve acordes vacios
        */

        if(nroDeAcorde < acordes.size()){ //Si no me excedi

            return acordes.get(nroDeAcorde)

        }else{

            return silencio

        }

    }

    method tocarSiguiente(){
        
        //Mostrar el siguiente acorde
        self.siguienteAcorde().mostrar()

        //Hacer que TODOS los acordes ANTERIORES AVANCEN
        if (nroDeAcorde > 0){ //Solo importa cuando pase el acorde 0

            //Tomo los acordes anteriores y los hago avanzar
            acordes.subList(0, nroDeAcorde - 1).forEach{unAcorde => unAcorde.avanzar()}

        }

        //Actualizar el nroDeAcorde
        nroDeAcorde += 1

    }


}

//Un ACORDE es un SET de 4 NOTAS (o menos)

class Acorde {

    const notas = #{} //Es un SET, ya que las notas de una acorde NO tiene ORDEN (se tocan a la vez) y ademas NO se REPITEN

    method mostrar(){ //La "imagen" de un acorde es la imagen de todas las notas que lo componen
        notas.forEach{unaNota => game.addVisual(unaNota)}
    }

    method borrar(){ //Para cuando salen de la pantalla
        notas.forEach{unaNota => game.removeVisual(unaNota)}
    }

    method avanzar(){ //Debe avanzar hasta llegar al borde

        //Suben todas las notas
        notas.forEach{unaNota => 

            if(unaNota.altura() <= 65){ //Si no salio del tablero, sube
                unaNota.avanzar()
            } else {
                self.borrar()//Sino, borro el acorde
            }
            
        }

    }


}

const silencio = new Acorde () //El acorde sin notas para caso base

//Las NOTAS son ELEMENTOS VISUALES con una imagen y una posicion que SOLO PUEDEN SUBIR

class NotaIzquierda {

    var imagen="Nota_Izquierda.png"

    var acierto = false 

    const x = xFlechaIzquierda

    var y = 0

    method position() = game.at(x, y)

    method image()=imagen 


    method avanzar() {
        y += distanciaEntreFlechas //El tamaño de las notas, 
    }

    method altura() = y //Para chequear si salio de la pantalla o no
    
}

class NotaArriba {

    var imagen="Nota_Arriba.png"

    var acierto = false 

    const x = xFlechaArriba

    var y = 0

    method position() = game.at(x, y)

    method image()=imagen 


    method avanzar() {
        y += distanciaEntreFlechas //El tamaño de las notas, 
    }

    method altura() = y //Para chequear si salio de la pantalla o no
    
}

class NotaAbajo {

    var imagen="Nota_Abajo.png"

    var acierto = false 

    const x = xFlechaAbajo

    var y = 0

    method position() = game.at(x, y)

    method image()=imagen 


    method avanzar() {
        y += distanciaEntreFlechas //El tamaño de las notas, 
    }

    method altura() = y //Para chequear si salio de la pantalla o no
    
}

class NotaDerecha {

    var imagen="Nota_Derecha.png"

    var acierto = false 

    const x = xFlechaDerecha

    var y = 0

    method position() = game.at(x, y)

    method image()=imagen 


    method avanzar() {
        y += distanciaEntreFlechas //El tamaño de las notas, 
    }

    method altura() = y //Para chequear si salio de la pantalla o no
    
}



//=============== CREACION DE CANCIONES ===============//
const cancionNivel1 = creadorDeCanciones.crearCancionNivel1()
object creadorDeCanciones{

    method crearCancionNivel1(){
        var cancion = new Cancion()

        5.times({i => cancion.agregarAcorde(silencio)})

        cancion.agregarAcorde(new Acorde(notas = #{new NotaIzquierda()}))
        cancion.agregarAcorde(silencio)
        cancion.agregarAcorde(silencio)
        cancion.agregarAcorde(new Acorde(notas = #{new NotaDerecha()}))
        cancion.agregarAcorde(silencio)
        cancion.agregarAcorde(silencio)
        cancion.agregarAcorde(new Acorde(notas = #{new NotaIzquierda()}))
        cancion.agregarAcorde(silencio)
        cancion.agregarAcorde(silencio)
        cancion.agregarAcorde(new Acorde(notas = #{new NotaDerecha()}))
        cancion.agregarAcorde(silencio)
        cancion.agregarAcorde(silencio)
        cancion.agregarAcorde(new Acorde(notas = #{new NotaArriba ()}))

        5.times({i => cancion.agregarAcorde(silencio)})

        cancion.agregarAcorde(new Acorde(notas = #{new NotaIzquierda()}))
        cancion.agregarAcorde(silencio)
        cancion.agregarAcorde(silencio)
        cancion.agregarAcorde(new Acorde(notas = #{new NotaDerecha()}))
        cancion.agregarAcorde(silencio)
        cancion.agregarAcorde(silencio)
        cancion.agregarAcorde(new Acorde(notas = #{new NotaIzquierda()}))
        cancion.agregarAcorde(silencio)
        cancion.agregarAcorde(silencio)
        cancion.agregarAcorde(new Acorde(notas = #{new NotaDerecha()}))
        cancion.agregarAcorde(silencio)
        cancion.agregarAcorde(silencio)
        cancion.agregarAcorde(new Acorde(notas = #{new NotaArriba ()}))

        5.times({i => cancion.agregarAcorde(silencio)})

        return cancion
    }
}












