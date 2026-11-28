
object mockCLock{
    var tiempoTransucrrido = 0

    method resetearTiempo(){
        tiempoTransucrrido = 0
    }

    method avanzarTiempo(cantidad){
        tiempoTransucrrido = tiempoTransucrrido + cantidad
    }

    method currentTime() = tiempoTransucrrido
}


object tiempo{

    var clock = io

    method currentTime() = clock.currentTime()

    method setearModoMock(){
        clock = mockCLock
        clock.resetearTiempo()
    }

    method setearModoReal(){
        clock = io
    }

    method resetearTiempo(){
        clock.resetearTiempo()
    }

    method avanzarTiempo(cantidad){
        clock.avanzarTiempo(cantidad)
    }
}