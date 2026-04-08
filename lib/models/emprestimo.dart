 // import 'package:flutter/material.dart';

class Emprestimo {
  final double valorEmprestimo;
  final int numeroConta;
  final String banco = "agiota"; // Exemplo de número de banco fixo
  final double taxaJuros; // Exemplo de taxa de juros fixa
  final double valorTotal;

  Emprestimo(this.valorEmprestimo, this.numeroConta, this.taxaJuros, this.valorTotal);

  @override
  String toString() {
    return "Emprestimo{valorEmprestimo: $valorEmprestimo, numeroConta: $numeroConta, banco: $banco, taxaJuros: $taxaJuros, valorTotal: $valorTotal}";
  }
}