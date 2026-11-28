class ListaCircular {
    const opciones=[]
    var indiceSeleccionActual = 0

    method seleccionActual() = opciones.get(indiceSeleccionActual)

    method opciones() = opciones

    
    method avanzar(cantidad) {
        indiceSeleccionActual = (indiceSeleccionActual + cantidad) % opciones.size()
    }

    method siguienteOpcion() {
        self.avanzar(1)
    }

    method anteriorOpcion() {
        self.avanzar(opciones.size() - 1)
    }
}