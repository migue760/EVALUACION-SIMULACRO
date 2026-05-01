class Animal {
  String nombre;
  String especie;
  int edad;

  // Constructor
  Animal(this.nombre, this.especie, this.edad);

  void hacerSonido() {
    print("El animal hace un sonido.");
  }

  void mostrarInfo() {
    print("Nombre: $nombre");
    print("Especie: $especie");
    print("Edad: $edad años");
  }

  bool esAdulto() {
    return edad >= 3;
  }
}

// Clase hija
class Perro extends Animal {

  Perro(String nombre, String especie, int edad)
      : super(nombre, especie, edad);

  @override
  void hacerSonido() {
    print("¡Guau! Soy $nombre");
  }

  void buscarPelota() {
    print("$nombre está buscando la pelota!");
  }
}

void main() {
  // Objeto Animal
  Animal animal = Animal("Michi", "Gato", 2);

  // Objeto Perro
  Perro perro = Perro("Firulais", "Canino", 4);

  print("=== ANIMAL ===");
  animal.hacerSonido();
  animal.mostrarInfo();
  print("¿Es adulto? ${animal.esAdulto()}");

  print("\n=== PERRO ===");
  perro.hacerSonido();
  perro.mostrarInfo();
  print("¿Es adulto? ${perro.esAdulto()}");

  perro.buscarPelota();
}
