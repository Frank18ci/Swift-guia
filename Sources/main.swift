// The Swift Programming Language
// https://docs.swift.org/swift-book

var nombre = "Luis"
var apellido: String = "Gonzalez"
let saludo = "Bienvenido a mi swift"
var juanito123 = 23
var 😎 = "Genial"
print(😎)
var num1: Int
var num2 = 10
var num: Int

var num3 : Float = 3.5
var PI: Float = 3.14159
var num4 = 55.34343
print(type(of: num4))

var verdad = true
let falso: Bool = false


var name: String = "Luis"
var empty = ""
var elemento = String()
let descripcion = """
Hola soy Franklin y soy desarrollador Swift
Me encanta programar y aprender nuevas tecnologías.
"""
print(descripcion)


//Interpolacion
var nombreCompletoInterpolado = "\(name) \(apellido)"
print(nombreCompletoInterpolado)

//Concatenación de cadenas
var nombreCompleto = name + " " + apellido
print(nombreCompleto)

var cadenanueva = "Holaa \(nombreCompleto)"

var numeroPrueba = 5
numeroPrueba += 5 // 10
numeroPrueba /= 5 // 2
numeroPrueba -= 5 // -3
numeroPrueba %= 5 // 2
print(numeroPrueba)

var edad = 26
if edad >= 18 && edad <= 25 {
    print("Eres Joven mayor de edad")
} else if !(edad <= 17) {
    print("Eres menor de edad")
} else {
    print("Default")
}

switch edad {
    case 18 ... 26:
        print("Eres Joven mayor de edad")
    case 0...17:
        print("Eres menor de edad")
    default:
        print("Default")
}
let character: Character = "e"
switch character {
    case "a", "e", "i", "o", "u":
        print("\(character) Es una vocal")
    case "b", "c", "d", "f", "g", "h", "j", "k", "l", "m", "n", "ñ", "p", "q", "r", "s", "t", "v", "w", "x", "y", "z":
        print("\(character) Es una consonante")
    default:
        print("El elemento no es ni vocal ni consonante")
}

//Rangos
// 1 ... 5 12345 Rango cerrado
// 1 ..< 5 1234 Rango abierto
// 2... ...2 123 Rango cerrado por un lado
// ..<5 Rango semicerrado por un lado
let leds = 80.5
switch leds {
    case ..<1:
        print("Apagado")
    case 1 ..< 50:
        print("Te falta mucho para llegar")
    case 50 ..< 80:
        print("Por poco le atinas")
    case 80..<81:
        print("Felicidades ganaste")
    case 81...:
        print("Te pasaste")
    default:
        print("No se puede igualar")
}

//Ciclos
for num in 0 ... 20 {
    print(num)
    if num == 5{
        print("Llegaste al 5")
        break;
    }
}

//while
var numero = 5
while numero <= 8 {
    print("el numero es \(numero)")
    numero += 1
}
repeat {
    print("El numero es \(numero)")
    numero += 1
} while numero <= 10

//Arreglos
var array: [String] = ["Elemento 1", "Elemento 2", "Elemento 3"]
array.append("Elemento 4")
array += ["Elemento 5", "Elemento 6"]
print(array)

print(array[array.count - 1]) // Último elemento

array.forEach { elemento in
    print(elemento)
}
array.insert("Franklin", at: 1)
print(array)
array.remove(at: array.count - 1) // Eliminar último elemento
array.removeLast() // Eliminar último elemento
for dato in array{
    print(dato)
}

//Set
var lista = ["tres", "dos", "uno"]
var copia = Set(lista)
copia.insert("uno")
print(copia)

//Tupla
var tupla = (saludo: "hello", 1, true, "Luis")
tupla.3 = "Daniel"
print(tupla.saludo)
//Diccionarios
var diccionarios: [String: String] = ["nombre": "Luis", "apellido": "Gonzalez"]
print(diccionarios["nombre"] ?? "No existe")
var numbers: [Int: String] = [1: "Uno", 2: "Dos", 3: "Tres"]
print(numbers[1] ?? "No existe")

//Funciones
func mostrarSaludo(name: String, lastName: String){
    print("Hola, bienvenido a Swift \(name) \(lastName)")
}

mostrarSaludo(name: "Luis", lastName: "Gonzalez")

func userAccess(name: String, lastName: String) -> (String, Int) {
    return name == "Frank" && lastName == "Carpio" ? ("Bienvenido", 1) : ("Error de credenciales", 0)
}
print(userAccess(name: "Frank", lastName: "Carpio"))
print(userAccess(name: "Frank", lastName: "Carpio2"))

var nombres = ["Luis", "Frank", "Daniel"]
func saludo(nombres: [String]) {
    for nombre in nombres {
        print("Hola, \(nombre)")
    }
}
saludo(nombres: nombres)

print("hola \(String(2))")
var anonacimiento = "2005"
var anoactual = 2025
var edadActual = anoactual - (Int(anonacimiento) ?? 0)
print("La edad es \(edadActual)")
var myname: String?
myname = "luis"
print(type(of: myname)) // Optional<String>
print(myname)
print(myname!)

var nuevoAnio: String = "2026"
var nuevoAnioInt: Int? = Int(nuevoAnio)
if(nuevoAnioInt != nil) {
    print("El nuevo año es \(nuevoAnioInt!)")
} else {
    print("No se pudo convertir el año")
}
if let na = nuevoAnioInt {
    print("El nuevo año es \(na)")
} else {
    print("No se pudo convertir el año")
}

class Pastel{
    var nombre: String = ""
    var peso: Float
    var sabor: String
    init(nombre: String, peso: Float, sabor: String){
        self.nombre = nombre
        self.peso = peso
        self.sabor = sabor
    }
    func totalWeight(floor: Int) -> Float {
        let pesoTotal = self.peso * Float(floor)
        return pesoTotal
    }
    func newName(nuevoNombre: String) -> String {
        self.nombre = nuevoNombre
        return self.nombre
    }
}

var pastelQueso = Pastel(nombre: "Pastel de Queso", peso: 1.5, sabor: "Dulce")
pastelQueso.sabor = "Queso con Frutas"
var pastelChocolate  = pastelQueso // Referencia al mismo objeto
pastelChocolate.sabor = "Chocolate"
print("El nombre del pastel es \(pastelQueso.nombre), su peso es \(pastelQueso.peso) kg y su sabor es \(pastelQueso.sabor)")

struct PastelStruct {
    var nombre: String
    var peso: Float
    var sabor: String
}
var pastelLeche = PastelStruct(nombre: "Pastel de Leche", peso: 1.2, sabor: "Dulce")
var pastelFresa = pastelLeche // Copia del objeto
pastelFresa.sabor = "Fresa"
print("El nombre del pastel es \(pastelLeche.nombre), su peso es \(pastelLeche.peso) kg y su sabor es \(pastelLeche.sabor)")
print("El nombre del pastel es \(pastelFresa.nombre), su peso es \(pastelFresa.peso) kg y su sabor es \(pastelFresa.sabor)")


pastelQueso.totalWeight(floor: 2)
pastelQueso.newName(nuevoNombre: "Pastel de Queso con Frutas")

class Boda:Pastel{
    var arreglos = true
    var piso = 3
}

var pastelBoda = Boda(nombre: "Pastel de Boda", peso: 3, sabor: "Vainilla")
pastelBoda.totalWeight(floor: 4)

class Cumpleaños: Pastel{
    var dedicacion = true
    func firmar(nombre: String) -> String{
        return "Felicidades \(nombre)"
    }
}

var luisPastel = Cumpleaños(nombre: "Pastel de Cumpleaños", peso: 2, sabor: "Chocolate")
luisPastel.firmar(nombre: "Luis")
