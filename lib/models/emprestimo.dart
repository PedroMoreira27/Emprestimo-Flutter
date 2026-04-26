// import 'package:flutter/material.dart';

class Emprestimo {
  final int? id;
  final double valorEmprestimo;
  final int numeroConta;
  final String banco;
  final double taxaJuros; // Exemplo de taxa de juros fixa
  final double valorTotal;

  Emprestimo({
    this.id,
    required this.valorEmprestimo,
    required this.numeroConta,
    this.banco = "agiota",
    required this.taxaJuros,
    required this.valorTotal,
  });

  // Factory para criar de Map (do banco)
  factory Emprestimo.fromMap(Map<String, dynamic> map) {
    return Emprestimo(
      id: map['id'],
      valorEmprestimo: map['valorEmprestimo'],
      numeroConta: map['numeroConta'],
      banco: map['banco'],
      taxaJuros: map['taxaJuros'],
      valorTotal: map['valorTotal'],
    );
  }

  // Converter para Map (para salvar no banco)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'valorEmprestimo': valorEmprestimo,
      'numeroConta': numeroConta,
      'banco': banco,
      'taxaJuros': taxaJuros,
      'valorTotal': valorTotal,
    };
  }

  @override
  String toString() {
    return "Emprestimo{id: $id, valorEmprestimo: $valorEmprestimo, numeroConta: $numeroConta, banco: $banco, taxaJuros: $taxaJuros, valorTotal: $valorTotal}";
  }
}
