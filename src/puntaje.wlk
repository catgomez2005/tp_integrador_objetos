import src.layout.*
import digitos.*
import constantes.*
import animacion.*
import menu.*

object contadorPuntaje inherits GraficadorDeDigitos(cantDigitos = 6) {
    
    var property puntaje = 0

    //El unico metodo que redefino, porque los digitos del puntaje son distintos a los de combos
    override method nuevoDigito() = new Digito(valores = ["Numeros_Puntaje/cero.png", "Numeros_Puntaje/uno.png", 
    "Numeros_Puntaje/dos.png", "Numeros_Puntaje/tres.png", "Numeros_Puntaje/cuatro.png", "Numeros_Puntaje/cinco.png", 
    "Numeros_Puntaje/seis.png", "Numeros_Puntaje/siete.png","Numeros_Puntaje/ocho.png", "Numeros_Puntaje/nueve.png"])

    

    method iniciar(){
        puntaje = 0
        self.mostrarPuntajeDuranteNivel()
    }

    method sumarPuntos(puntos,precision){
        
        if(precision < errorMaximo){

            puntaje = puntaje + (puntos + 5)* contadorCombo.multiplicador()
            
        } else {

            puntaje = puntaje + puntos

        }
        
        self.actualizar(puntaje)

    }

    method borrarPuntaje() {
        self.borrarDigitos()
    }

    method mostrarPuntajeDuranteNivel(){

        self.mostrarDigitos(xPuntajeDuranteNivel,yPuntajeDuranteNivel)
        self.actualizar(puntaje)

    }

    method mostrarPuntajeAlFinalDelNivel(){

        self.borrarPuntaje()

        self.mostrarDigitos(xPuntajeFinalNivel,yPuntajeFinalNivel)
        self.actualizar(puntaje)

    }

}


object contadorCombo inherits GraficadorDeDigitos(cantDigitos = 3){


    var notasSeguidas = 0
    var multiplicadorPorCombo = 1

    var enPantalla = false
    const imagen = "Numeros_Combo/Combo.png"
    const posicion = game.at(75, yComboDuranteNivel)
    

    override method nuevoDigito() = new Digito(valores = ["Numeros_Combo/cero.png", "Numeros_Combo/uno.png", 
    "Numeros_Combo/dos.png", "Numeros_Combo/tres.png", "Numeros_Combo/cuatro.png", "Numeros_Combo/cinco.png", 
    "Numeros_Combo/seis.png", "Numeros_Combo/siete.png","Numeros_Combo/ocho.png", "Numeros_Combo/nueve.png"])

    method image() = imagen

    method position() = posicion
    
    method multiplicador() = multiplicadorPorCombo //Se puede poner aca la logica de seguirCombo

    method iniciar(){

        notasSeguidas=0
        multiplicadorPorCombo=1

    }

    method seguirCombo(){

        notasSeguidas += 1

        if (notasSeguidas >= 2){
            
            multiplicadorPorCombo = 1 + notasSeguidas/10

            self.mostrarDuranteNivel()

        }
        
        const dificultad = opcionesDeDificultad.seleccionActual()

        //Apenas se alcanza el combo minimo cambia el fondo
        if(notasSeguidas == dificultad.comboParaRecuperarVida()){
            fondoNivel.fondoPorAlcanzarCombo()
        }
        //Si la dificultad actual me permite ganar vida por combo y la cantidad de notas seguidas supero el combo indicado le sumo vida
        if(dificultad.puedeRecuperarVida() and notasSeguidas % dificultad.comboParaRecuperarVida()==0){

            contadorVidas.ganarVida()

        }

        
    }

    method romperCombo() {
        
        notasSeguidas = 0
        multiplicadorPorCombo = 1

        //Como se rompe dejo de mostrar el visual
        self.borrar()
        fondoNivel.fondoPorRomperCombo()
        

    }

    method borrar(){

        if (enPantalla){ //Para no hacer un removeVisual de algo que no esta, mas eficiente que game.hasVisual

            self.borrarDigitos()

            game.removeVisual(self)

            enPantalla = false
        }
    }

    method mostrarDuranteNivel(){


        if(not enPantalla){ //Lo tengo que agregar

            game.addVisual(self)
            self.mostrarDigitos(xComboDuranteNivel,yComboDuranteNivel)
            enPantalla = true
        }

        self.actualizar(notasSeguidas)

    }


}


