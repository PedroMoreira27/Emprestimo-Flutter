import 'package:flutter/material.dart';
import '../models/emprestimo.dart';
import '../services/database_helper.dart';

class DebugScreen extends StatefulWidget {
  @override
  State<DebugScreen> createState() => _DebugScreenState();
}

class _DebugScreenState extends State<DebugScreen> {
  List<Emprestimo> _emprestimos = [];
  String _caminhoDb = '';

  @override
  void initState() {
    super.initState();
    _carregarDados();
  }

  Future<void> _carregarDados() async {
    List<Emprestimo> emprestimos = await DatabaseHelper().getEmprestimos();
    setState(() {
      _emprestimos = emprestimos;
    });

    // Mostrar caminho do banco de dados
    print('Banco de dados localizado em: ${_emprestimos.length} registros');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Debug - Dados SQLite'),
        backgroundColor: Colors.deepPurple,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Total de Empréstimos: ${_emprestimos.length}',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 20),
                  Text(
                    'Dados do Banco:',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: _emprestimos.length,
              itemBuilder: (context, index) {
                final emp = _emprestimos[index];
                return Card(
                  margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ExpansionTile(
                    title: Text('Empréstimo #${emp.id}'),
                    subtitle: Text('Valor: ${emp.valorEmprestimo}'),
                    children: [
                      Padding(
                        padding: EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildInfoRow('ID', emp.id.toString()),
                            _buildInfoRow(
                              'Valor Empréstimo',
                              'R\$ ${emp.valorEmprestimo}',
                            ),
                            _buildInfoRow(
                              'Número Conta',
                              emp.numeroConta.toString(),
                            ),
                            _buildInfoRow('Banco', emp.banco),
                            _buildInfoRow(
                              'Taxa de Juros',
                              '${(emp.taxaJuros * 100).toStringAsFixed(2)}%',
                            ),
                            _buildInfoRow(
                              'Valor Total',
                              'R\$ ${emp.valorTotal.toStringAsFixed(2)}',
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: _carregarDados,
              icon: Icon(Icons.refresh),
              label: Text('Atualizar'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              ),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.grey[700],
            ),
          ),
          Text(value, style: TextStyle(fontSize: 14, color: Colors.black87)),
        ],
      ),
    );
  }
}
