import niveles.* 
import constantes.*
import src.listaCircular.ListaCircular


 const opcionesMenu = new ListaCircular(
    opciones=[
            new OpcionMenu(
                imagenDefault="Menu/Nivel_1_Sin_Seleccionar.png",
                imagenRecuadrada="Menu/Nivel_1_Seleccion.png",
                posicion = game.at(xBoton,yPrimerBoton),
                accion = { nuevoNivel.crearNivel1().iniciar() }
            ),
            new OpcionMenu(
                imagenDefault="Menu/Nivel_2_Sin_Seleccionar.png",
                imagenRecuadrada="Menu/Nivel_2_Seleccion.png",
                posicion = game.at(xBoton,ySegundoBoton),
                accion = { nuevoNivel.crearNivel2().iniciar()  }
            ),
            new OpcionMenu(
                imagenDefault="Menu/Nivel_3_Sin_Seleccionar.png",
                imagenRecuadrada="Menu/Nivel_3_Seleccion.png",
                posicion = game.at(xBoton,yTercerBoton),
                accion = { nuevoNivel.crearNivel3().iniciar() }
            ),
            
            opcionesDeDificultad
                  
        ]
)



object menuInicial{

    const lista=opcionesMenu

    method lista() = lista   // para los tests

    method inicializarMenu(){

        //Cargo el fondo
        game.addVisual(fondoMenu)

        //Muestro las opciones
        self.mostrarMenu()
        lista.seleccionActual().estaRecuadrada(true)

        //Controles de seleccion
        keyboard.up().onPressDo({self.retrocederOpcion()})
        keyboard.down().onPressDo({self.avanzarOpcion()})
        keyboard.enter().onPressDo({self.ejecutarOpcionSeleccionada()})

    }

    method avanzarOpcion() {
      lista.seleccionActual().desRecuadrar()
      lista.siguienteOpcion()
      lista.seleccionActual().recuadrar()
    }

    method retrocederOpcion() {
      lista.seleccionActual().desRecuadrar()
      lista.anteriorOpcion()
      lista.seleccionActual().recuadrar()
    }

    method mostrarMenu(){
        lista.opciones().forEach({opcion => game.addVisual(opcion)})
    }

    method eliminarMenu(){
        lista.opciones().forEach({opcion => game.removeVisual(opcion)})
        game.removeVisual(fondoMenu)
        keyboard.up().clean()
        keyboard.down().clean()
        keyboard.enter().clean()
    }

    method ejecutarOpcionSeleccionada() {
        const opcion = lista.seleccionActual()
        opcion.accionar() 
    }
    
}

class OpcionMenu{


    const imagenDefault = ""
    method imagenDefault()=imagenDefault

    const imagenRecuadrada = ""
    method imagenRecuadrada()=imagenRecuadrada

    var property estaRecuadrada = false
    
    var posicion = game.at(0,0)
    method position() = posicion

    const accion=""               // Contiene la logica que se va a usar el momento que se seleccione la opcion. Por ejemplo los niveles

    method recuadrar(){
        estaRecuadrada = true
    }

    method desRecuadrar() {
      estaRecuadrada = false
    }

    method image(){
        if(estaRecuadrada)
            return imagenRecuadrada
        return imagenDefault    
    }

    method accionar(){
        menuInicial.eliminarMenu()
        accion.apply()
    }
}


class OpcionMenuMultiEstado inherits OpcionMenu{

    const opciones

    override method accionar() {

        opciones.seleccionActual().desRecuadrar()
        opciones.siguienteOpcion()
        opciones.seleccionActual().recuadrar()

    }

    override method image(){
  
        if(estaRecuadrada)
            return opciones.seleccionActual().imagenRecuadrada()
        return opciones.seleccionActual().imagenDefault()
        
    }

    method seleccionActual() = opciones.seleccionActual()
}

object fondoMenu{

    method position() = game.at(0,0)

    method image()="Menu/Fondo_Menu.png"

}

const opcionesDeDificultad = new OpcionMenuMultiEstado(posicion = game.at(xBoton,yCuartoBoton), opciones=new ListaCircular(opciones=[modoFacil, modoMedio, modoDificil]))

class Dificultad inherits OpcionMenu{

    const velocidad

    method velocidad()=velocidad

    const puedeRecuperarVida

    method puedeRecuperarVida() = puedeRecuperarVida

    const comboMinimo = 1

    method comboParaRecuperarVida() = comboMinimo

}

const modoFacil = new Dificultad(   imagenDefault="Menu/Modo_Facil_Sin_Seleccionar.png", 
                                    imagenRecuadrada="Menu/Modo_Facil_Seleccion.png",
                                    velocidad=5,
                                    puedeRecuperarVida=true,
                                    comboMinimo=5)

const modoMedio = new Dificultad(   imagenDefault="Menu/Modo_Medio_Sin_Seleccionar.png", 
                                    imagenRecuadrada="Menu/Modo_Medio_Seleccion.png",
                                    velocidad=10,
                                    puedeRecuperarVida=true,
                                    comboMinimo=10)

const modoDificil = new Dificultad( imagenDefault="Menu/Modo_Dificil_Sin_Seleccionar.png", 
                                    imagenRecuadrada="Menu/Modo_Dificil_Seleccion.png",
                                    velocidad=10,
                                    puedeRecuperarVida=false)