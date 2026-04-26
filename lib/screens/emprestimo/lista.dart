import 'package:flutter/material.dart';
import 'formulario.dart';
import '../../models/emprestimo.dart';
import '../../services/database_helper.dart';
import '../debug_screen.dart';

class ListaEmprestimos extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return ListaEmprestimoState();
  }
}

class ListaEmprestimoState extends State<ListaEmprestimos> {
  static const _tituloAppBar = 'Emprestimos';
  List<Emprestimo> _emprestimos = [];

  @override
  void initState() {
    super.initState();
    _carregarEmprestimos();
  }

  Future<void> _carregarEmprestimos() async {
    try {
      List<Emprestimo> emprestimos = await DatabaseHelper().getEmprestimos();
      setState(() {
        _emprestimos = emprestimos;
      });
    } catch (e) {
      print('Erro ao carregar empréstimos: $e');
      // Opcional: mostrar snackbar
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Erro ao carregar empréstimos')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _tituloAppBar,
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),

        backgroundColor: const Color.fromRGBO(255, 0, 0, 1),
        actions: [
          IconButton(
            icon: Icon(Icons.bug_report),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => DebugScreen()),
              );
            },
            tooltip: 'Debug - Ver dados SQLite',
          ),
        ],
      ),

      body: ListView.builder(
        itemCount: _emprestimos.length,
        itemBuilder: (context, indice) {
          final emprestimo = _emprestimos[indice];
          return ItemEmprestimo(emprestimo);
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          print("Botão + Pressionado!");

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) {
                return FormularioEmprestimo();
              },
            ),
          ).then((emprestimoRecebida) => _atualiza(emprestimoRecebida));
        },
        child: Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  void _atualiza(Emprestimo? emprestimoRecebida) {
    if (emprestimoRecebida != null) {
      _carregarEmprestimos(); // Recarregar lista após adicionar
    }
  }
}

class ItemEmprestimo extends StatelessWidget {
  final Emprestimo _emprestimo;

  ItemEmprestimo(this._emprestimo);

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(Icons.monetization_on),
        title: Text(
          "Juros: ${_emprestimo.taxaJuros.toString()} - Total: ${_emprestimo.valorTotal.toString()}",
        ),
        subtitle: Text(
          "Número Conta: ${_emprestimo.numeroConta.toString()} - Banco: ${_emprestimo.banco}",
        ),
        trailing: Text(
          "Valor Emprestimo: ${_emprestimo.valorEmprestimo.toString()}",
        ),
      ),
    );
  }
}
