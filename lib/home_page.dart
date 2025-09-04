import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  TextEditingController _txtCep = TextEditingController();
  String _cidade = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          TextField(
            controller: _txtCep,
            style: TextStyle(fontSize: 40),
            decoration: InputDecoration(
              labelText: 'CEP:',
            ),
          ),

          ElevatedButton(
            onPressed: _consultaCep,
            child: Text('Consulta Cep'),
          ),
          Text(
            _cidade,
            style: Theme.of(context).textTheme.headlineLarge,
          ),
        ],
      ),
    );
  }

  _consultaCep() async {
    final cep = _txtCep.text;
    final endereco = 'https://viacep.com.br/ws/$cep/json/';
    // faz o parse da url
    final url = Uri.parse(endereco);
    // faz. consulta via get
    final resposta = await http.get(url);
    // verifica se deu sucesso
    if (resposta.statusCode == 200) {
      final viaCep = jsonDecode(resposta.body);

      setState(() {
        _cidade = viaCep['localidade'] + '/' + viaCep['estado'];
      });
    }
  }
}
