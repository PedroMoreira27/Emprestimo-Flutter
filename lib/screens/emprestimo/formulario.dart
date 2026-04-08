import 'package:flutter/material.dart';
import '../../components/editor.dart';
import '../../models/emprestimo.dart';

class FormularioEmprestimo extends StatefulWidget {
  final TextEditingController _controladorCampoNumeroConta =
      TextEditingController();
  final TextEditingController _controladorCampoValorEmprestimo = TextEditingController();
  final TextEditingController _controladorCampoTaxaJuros = TextEditingController();

  @override
  State<StatefulWidget> createState() {
    return FormularioEmprestimoState();
  }
}

class FormularioEmprestimoState extends State<FormularioEmprestimo> {
  
  static const _tituloAppBar = 'Criando Emprestimo';
  static const _rotuloCampoValorEmprestimo = 'Valor Emprestimo';
  static const _dicaCampoValorEmprestimo = '0.00';

  static const _rotuloCampoTaxaJuros = 'Taxa de Juros';
  static const _dicaCampoTaxaJuros = '0.05';

  static const _rotuloCampoNumeroConta = 'Número Conta';
  static const _dicaCampoNumeroConta = '0000';
  static const _textBotaoConfirmar = 'Confirmar';

  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _tituloAppBar,
          // style: TextStyle(
          //   color: Colors.white70,
          //   fontSize: 20,
          //   fontWeight: FontWeight.bold,
          // ),
        ),
        //backgroundColor: const Color.fromRGBO(33, 150, 243, 1),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            Editor(
              controlador: widget._controladorCampoNumeroConta,
              rotulo: _rotuloCampoNumeroConta,
              dica: _dicaCampoNumeroConta,
              icone: Icons.people,
            ),

            Editor(
              controlador: widget._controladorCampoValorEmprestimo,
              rotulo: _rotuloCampoValorEmprestimo,
              dica: _dicaCampoValorEmprestimo,
              icone: Icons.monetization_on,
            ),

            Editor(
              controlador: widget._controladorCampoTaxaJuros,
              rotulo: _rotuloCampoTaxaJuros,
              dica: _dicaCampoTaxaJuros,
              icone: Icons.percent,
            ),

            ElevatedButton(
              child: Text(_textBotaoConfirmar),
              onPressed: () {
                debugPrint("Clicou no Confirmar!");
                _criaEmprestimo(
                  context,
                  widget._controladorCampoNumeroConta,
                  widget._controladorCampoValorEmprestimo,
                  widget._controladorCampoTaxaJuros,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

void _criaEmprestimo(
  BuildContext context,
  TextEditingController controladorCampoNumeroConta,
  TextEditingController controladorCampoValorEmprestimo,
  TextEditingController controladorCampoTaxaJuros, 
) {
  final int? numeroConta = int.parse(controladorCampoNumeroConta.text);
  final double? valorEmprestimo = double.parse(controladorCampoValorEmprestimo.text);
  final double? taxaJuros = double.parse(controladorCampoTaxaJuros.text);

  if (numeroConta != null && valorEmprestimo != null && taxaJuros != null) {
    final emprestimoCriado = Emprestimo(valorEmprestimo, numeroConta, taxaJuros, valorEmprestimo * (1 + taxaJuros));
    debugPrint("Criando Transferência...");
    debugPrint("$emprestimoCriado");
    Navigator.pop(context, emprestimoCriado);
  }
}