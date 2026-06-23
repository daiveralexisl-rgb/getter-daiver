class CuentaBancaria {
  String _nombreTitular;
  int _numeroCuenta;
  double _saldoActual;

  CuentaBancaria(this._nombreTitular, this._numeroCuenta, this._saldoActual);

  String get nombreTitular => _nombreTitular;
  int get numeroCuenta => _numeroCuenta;
  double get saldoActual => _saldoActual;

  set saldoActual(double nuevoSaldo) {
    if (nuevoSaldo >= 0) {
      _saldoActual = nuevoSaldo;
    } else {
      print("Saldo inválido");
    }
  }

  void consultarCuenta() {
    print("===== DATOS DE LA CUENTA =====");
    print("Titular: $_nombreTitular");
    print("Número de Cuenta: $_numeroCuenta");
    print("Saldo Actual: \$${_saldoActual.toStringAsFixed(2)}");
  }

  void depositar(double monto) {
    if (monto > 0) {
      saldoActual = _saldoActual + monto;
      print("Depósito exitoso de \$${monto.toStringAsFixed(2)}");
    } else {
      print("Monto inválido");
    }
  }
}

void main() {
  CuentaBancaria cuenta1 = CuentaBancaria("María López", 100200300, 3500.50);

  cuenta1.consultarCuenta();

  print("\nConsultando mediante getters:");
  print("Titular: ${cuenta1.nombreTitular}");
  print("Cuenta: ${cuenta1.numeroCuenta}");
  print("Saldo: \$${cuenta1.saldoActual}");

  print("\n===== DEPÓSITO =====");
  cuenta1.depositar(200);

  print("\nSaldo después del depósito:");
  print("\$${cuenta1.saldoActual.toStringAsFixed(2)}");
}
