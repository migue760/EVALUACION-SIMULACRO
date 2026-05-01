class CuentaBancaria {
  String titular;
  String numeroCuenta;
  double saldo;

  // Constructor
  CuentaBancaria(this.titular, this.numeroCuenta, this.saldo);

  void depositar(double monto) {
    if (monto > 0) {
      saldo += monto;
      print("Depósito realizado. Nuevo saldo: $saldo");
    } else {
      print("Monto inválido para depósito.");
    }
  }

  void retirar(double monto) {
    if (monto <= 0) {
      print("Monto inválido.");
    } else if (monto <= saldo) {
      saldo -= monto;
      print("Retiro exitoso. Nuevo saldo: $saldo");
    } else {
      print("Fondos insuficientes.");
    }
  }

  void mostrarEstado() {
    print("Titular: $titular");
    print("Número de cuenta: $numeroCuenta");
    print("Saldo: $saldo");
  }
}

// Clase hija
class CuentaEmpresarial extends CuentaBancaria {
  double limiteCredito;

  CuentaEmpresarial(String titular, String numeroCuenta, double saldo, this.limiteCredito)
      : super(titular, numeroCuenta, saldo);

  void solicitarCredito(double monto) {
    if (monto <= limiteCredito) {
      saldo += monto;
      print("Crédito aprobado. Nuevo saldo: $saldo");
    } else {
      print("Crédito rechazado. Excede el límite permitido.");
    }
  }
}

void main() {
  print("=== CUENTA BANCARIA ===");

  CuentaBancaria cuenta = CuentaBancaria("Juan Pérez", "123456", 1000);

  cuenta.depositar(500);
  cuenta.retirar(300);
  cuenta.retirar(2000); // retiro inválido

  print("\n=== CUENTA EMPRESARIAL ===");

  CuentaEmpresarial empresa = CuentaEmpresarial("Empresa SRL", "789456", 2000, 5000);

  empresa.mostrarEstado();

  empresa.solicitarCredito(3000); // aprobado
  empresa.solicitarCredito(6000); // rechazado
}