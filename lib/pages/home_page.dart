import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/car_model.dart';
import 'package:flutter_application_1/pages/car_form_page.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({required this.title, super.key});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<Car> cars = [];
  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    _getCars();
  }

  Future<void> _getCars() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      var dio = Dio(
        BaseOptions(
          connectTimeout: const Duration(seconds: 30),
          baseUrl: 'https://6912665e52a60f10c8218ab7.mockapi.io/api/v1',
        ),
      );

      var response = await dio.get('/cars');

      List listaData = response.data;

      cars = listaData.map((json) => Car.fromJson(json)).toList();
    } catch (e) {
      errorMessage = "Failed to load data. Check your MockAPI or JSON fields.";
    }

    setState(() => isLoading = false);
  }

  void _addCar() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const CarFormPage()),
    ).then((_) {
      _getCars(); // refresh after returning
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),

      body: isLoading
          ? const Center(child: CircularProgressIndicator())

          : errorMessage != null
              ? Center(child: Text(errorMessage!))

              : cars.isEmpty
                  ? const Center(child: Text("No cars found. Add one!"))

                  : ListView.builder(
                      itemCount: cars.length,
                      itemBuilder: (context, index) {
                        final car = cars[index];

                        return ListTile(
                          leading: const Icon(Icons.directions_car),
                          title: Text("${car.type} ${car.model}"),
                          subtitle: Text(
                              "Year: ${car.year} • Automatic: ${car.automatic ? "Yes" : "No"}"),
                          trailing:
                              Text("\$${car.price.toStringAsFixed(2)}"),
                        );
                      },
                    ),

      floatingActionButton: FloatingActionButton(
        onPressed: _addCar,
        child: const Icon(Icons.add),
      ),
    );
  }
}
