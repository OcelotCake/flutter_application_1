import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class TarefaFormPage extends StatefulWidget {
  const TarefaFormPage({super.key});

  @override
  State<TarefaFormPage> createState() => _TarefaFormPageState();
}

class _TarefaFormPageState extends State<TarefaFormPage> {
  late TextEditingController controllerDescricao;
  late TextEditingController controllerTitulo;

  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void initState() {
    controllerDescricao = TextEditingController();
    controllerTitulo = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    controllerDescricao.dispose();
    controllerTitulo.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Cadastrar Tarefa')),
      body: Form(
        key: formKey,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: controllerTitulo,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Digite um titulo para a tarefa.',
                ),
                validator: (value) => _validaCamposTitulo(),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: controllerDescricao,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Digite uma descrição para a tarefa.',
                ),
                validator: (value) => _validaCamposDescricao(),
              ),
            ),
            ElevatedButton.icon(
              onPressed: _salvarTarefa,
              label: Text('Salvar Tarefa'),
              icon: Icon(Icons.save_alt_outlined),
            ),
          ],
        ),
      ),
    );
  }

  String? _validaCamposDescricao() {
    var descricaoTarefa = controllerDescricao.text;
    if (descricaoTarefa.trim().isEmpty) {
      return "Você precisa digitar uma descrição";
    }
    return null;
  }

  String? _validaCamposTitulo() {
    var titulo = controllerTitulo.text;
    if (titulo.trim().isEmpty) {
      return "Você precisa digitar um titulo";
    }
    return null;
  }

  Future<void> _salvarTarefa() async {
    var titulotarefa = controllerTitulo.text;
    var descricaoTarefa = controllerDescricao.text;

    if (formKey.currentState?.validate() == true) {
      ///SALVAR
      var dio = Dio(
        BaseOptions(
          connectTimeout: Duration(seconds: 30),
          baseUrl: 'https://6912665e52a60f10c8218ab7.mockapi.io/api/v1/tarefa',
        ),
      );
      await dio.post(
        '/tarefa',
        data: {'titulo': titulotarefa, 'descricao': descricaoTarefa},
      );
      if (context.mounted) {
        // ignore: use_build_context_synchronously
        Navigator.pop(context);
      }
    }
  }
}

//stf para gerar uma nova pagina stateful widget
