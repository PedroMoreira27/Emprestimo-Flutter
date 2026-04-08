import 'package:flutter/material.dart';
import 'formulario.dart';
import '../../models/emprestimo.dart';

class ListaEmprestimos extends StatefulWidget {
  final List<Emprestimo> _emprestimos = [];
  @override
  State<StatefulWidget> createState() {
    return ListaEmprestimoState();
  }
}

class ListaEmprestimoState extends State<ListaEmprestimos> {
  static const _tituloAppBar = 'Emprestimos';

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
      ),

      body: ListView.builder(
        itemCount: widget._emprestimos.length,
        itemBuilder: (context, indice) {
          final emprestimo = widget._emprestimos[indice];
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
      setState(() {
        widget._emprestimos.add(emprestimoRecebida);
      });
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
