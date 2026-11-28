const invencible = false// El personaje no pierde vida nunca si es true
const modoEscritura = false

//=============== DIRECCIONES ===============//

//Lo usan tanto las notas como los botones de flechas

class Direccion {

    const string 
    override method toString() = string

    const x
    
    method x() = x

    const imagenNotaCorta
    method imagenNotaCorta() = imagenNotaCorta

    method yMaximo() = 65
    method yMaximoNotaLarga() = -58

    const inicioImagenNotaLarga
    method inicioImagenNotaLarga() = inicioImagenNotaLarga
    
}

const izquierda = new Direccion (string="izquierda", x=-8, imagenNotaCorta="Notas_Cortas/Nota_Izquierda.png", inicioImagenNotaLarga="Notas_Largas/Izquierda_")

const arriba = new Direccion (string="arriba", x=8, imagenNotaCorta="Notas_Cortas/Nota_Arriba.png", inicioImagenNotaLarga="Notas_Largas/Arriba_")

const abajo = new Direccion (string="abajo", x=24, imagenNotaCorta="Notas_Cortas/Nota_Abajo.png", inicioImagenNotaLarga="Notas_Largas/Abajo_")

const derecha = new Direccion (string="derecha", x=40, imagenNotaCorta="Notas_Cortas/Nota_Derecha.png", inicioImagenNotaLarga="Notas_Largas/Derecha_")


//=============== SISTEMA DE NOTAS ===============//

const ticks = 200
const inicioZonaDeNotas = 50
const finZonaDeNotas = 70

const yFlechas=65
const yFlechasLargas = -58
const variacionAltura = yFlechas - yFlechasLargas

const puntosPorPresionar = 10
const puntosPorMantener = 5
const errorMaximo = 5 //Lo maximo que se puede alejar una nota de la altura ideal para que cuente como perfect

const maxAcordesEnPantalla = 7

//=============== MENU ===============//

const yPrimerBoton = 70
const ySegundoBoton = 50
const yTercerBoton = 30
const yCuartoBoton = 10

const xBoton = 25

const cantOpciones = 4


//=============== PUNTAJE Y COMBOS ===============//

const distanciaEntreDigitos = 4

const xPuntajeDuranteNivel = 99
const yPuntajeDuranteNivel = 80

const xPuntajeFinalNivel = 40
const yPuntajeFinalNivel = 20

//=============== COMBOS ===============//

const xComboDuranteNivel = 103
const yComboDuranteNivel = 70


//=============== PERSONAJE Y BARRA DE VIDA ===============//

const xBarraDeVida = 62
const yBarraDeVida = 1

const xPersonaje = 62
const yPersonaje = 10

//================ PUNTAJE ==============//

const xPuntaje = 17
const yPuntaje = 60

//================ Dificultad ===============//

const velocidadDificultadAlta = 15 
const velocidadDificultadMedia = 10
const velocidadDificultadBaja = 5 

