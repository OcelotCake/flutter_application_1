import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/tarefa_model.dart';
import 'package:flutter_application_1/pages/tarefa_form_page.dart';
import 'package:flutter_application_1/widgets/subtitulo_widget.dart';

class MyHomePage extends StatefulWidget {
  MyHomePage({super.key, required this.title, required this.subtitulo});

  final String title;
  final String subtitulo;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class StatefulWidget {
}

class _MyHomePageState extends State<MyHomePage> {
  List<Tarefa> tarefas = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _getTarefas();
  }

  Future<void> _getTarefas() async {
    setState(() => isLoading = true);

    var dio = Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 30),
        baseUrl: 'https://6912665e52a60f10c8218ab7.mockapi.io/api/v1',
      ),
    );

    var response = await dio.get('/tarefa');

    // Delay fake loading (optional)
    await Future.delayed(const Duration(seconds: 2));

    var listaData = response.data as List;

    tarefas = listaData
        .map((data) => Tarefa(
              titulo: data['titulo'],
              descricao: data['descricao'],
            ))
        .toList();

    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Row(
          children: [
            Text(widget.title),
            const SizedBox(width: 8),
            SubtituloWidget(label: widget.subtitulo),
          ],
        ),
      ),

      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: tarefas.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: const Icon(Icons.task),
                  title: Text(tarefas[index].titulo),
                  subtitle: Text(tarefas[index].descricao),
                  trailing: const Icon(Icons.arrow_right_alt_outlined),
                );
              },
            ),

      floatingActionButton: FloatingActionButton(
        onPressed: _adicionarTarefa,
        child: const Icon(Icons.add),
      ),
    );
  }

  void _adicionarTarefa() {
    Navigator.of(context)
        .push(MaterialPageRoute(builder: (context) => TarefaFormPage()))
        .then((_) {
      tarefas.clear();
      _getTarefas();
    });
  }
}
