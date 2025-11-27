import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/car_model.dart';

class CarFormPage extends StatefulWidget {
  const CarFormPage({super.key});

  @override
  State<CarFormPage> createState() => _CarFormPageState();
}

class _CarFormPageState extends State<CarFormPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController typeController = TextEditingController();
  final TextEditingController modelController = TextEditingController();
  final TextEditingController yearController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  bool automatic = false;

  bool isSaving = false;

  Future<void> _saveCar() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => isSaving = true);

    final dio = Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 30),
        baseUrl: 'https://6912665e52a60f10c8218ab7.mockapi.io/api/v1/cars',
      ),
    );

    final car = Car(
      type: typeController.text,
      model: modelController.text,
      year: int.parse(yearController.text),
      automatic: automatic,
      price: double.parse(priceController.text),
      id: '',
    );

    await dio.post('/cars', data: car.toJson());

    // -------- FIX: mounted checks --------
    if (!mounted) return;
    setState(() => isSaving = false);

    if (!mounted) return;
    Navigator.pop(context);
    // -------------------------------------
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Car"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: typeController,
                decoration: const InputDecoration(labelText: "Type (Sedan, SUV, etc.)"),
                validator: (value) => value!.isEmpty ? "Required field" : null,
              ),

              TextFormField(
                controller: modelController,
                decoration: const InputDecoration(labelText: "Model"),
                validator: (value) => value!.isEmpty ? "Required field" : null,
              ),

              TextFormField(
                controller: yearController,
                decoration: const InputDecoration(labelText: "Year"),
                keyboardType: TextInputType.number,
                validator: (value) =>
                    value!.isEmpty ? "Required" : int.tryParse(value) == null ? "Invalid year" : null,
              ),

              SwitchListTile(
                title: const Text("Automatic Transmission"),
                value: automatic,
                onChanged: (value) => setState(() => automatic = value),
              ),

              TextFormField(
                controller: priceController,
                decoration: const InputDecoration(labelText: "Price"),
                keyboardType: TextInputType.number,
                validator: (value) =>
                    value!.isEmpty ? "Required" : double.tryParse(value) == null ? "Invalid price" : null,
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: isSaving ? null : _saveCar,
                child: isSaving
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text("Save"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
