
import constantes.*

//Clase generica de graficador de digitos, utilizada por contador de Puntaje y el contador de Combos
class GraficadorDeDigitos{

    const cantDigitos

    var property digitos = self.inicializarListaDigitos()

    method inicializarListaDigitos() {
        const lista = []
        cantDigitos.times {
            _ => lista.add(self.nuevoDigito())
        }
        return lista
    }

    method actualizar(valor){

        var val = valor
        var indiceDigito = 0

        cantDigitos.times({
            _ =>
            digitos.get(indiceDigito).actualizarValor(val % 10)
            val = val.div(10)
            indiceDigito = indiceDigito + 1
        })

    }

    method mostrarDigitos(xInicial, yInicial){
        
        //Actualizo su posicion y los agrego en pantalla
        var xDiff = 0
        digitos.forEach({ 
            unDigito => 
            
            unDigito.cambiarPosicion(xInicial + xDiff, yInicial)

            game.addVisual(unDigito)

            xDiff = xDiff - distanciaEntreDigitos 
            }
        )

    }

    method borrarDigitos() {
        digitos.forEach({unDigito => game.removeVisual(unDigito)})
    }

    method nuevoDigito(){} //Firma que depende de si es para puntos o para combos

}


class Digito{

    const valores

    var image = valores.get(0)
    method image()=image


    var posicion = game.at(0, 0)

    method position()=posicion

    method cambiarPosicion(_x,_y) {
      posicion = game.at(_x, _y)
    }

    method actualizarValor(digito){

        if(digito.between(0, 9) )
            image = valores.get(digito)
    }

}

