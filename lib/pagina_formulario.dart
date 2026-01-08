import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'validadores.dart';

class PaginaFormulario extends StatefulWidget {
  const PaginaFormulario({Key? key}) : super(key: key);

  @override
  State<PaginaFormulario> createState() => _PaginaFormularioState();
}

class _PaginaFormularioState extends State<PaginaFormulario> {
  
  final _claveFormulario = GlobalKey<FormState>();
  
  final _controladorCedula = TextEditingController();
  final _controladorCorreo = TextEditingController();
  final _controladorContrasena = TextEditingController();
  
  bool _ocultarContrasena = true;

  @override
  void dispose() {
    _controladorCedula.dispose();
    _controladorCorreo.dispose();
    _controladorContrasena.dispose();
    super.dispose();
  }

  void _enviarFormulario() {
    if (_claveFormulario.currentState!.validate()) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Row(
            children: [
              Icon(Icons.check_circle, color: Colors.green, size: 30),
              SizedBox(width: 10),
              Text('Exito'),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Formulario rellenado correctamente'),
              const SizedBox(height: 16),
              Text('Cedula: ${_controladorCedula.text}'),
              Text('Correo: ${_controladorCorreo.text}'),
              const Text('Contrasena: ********'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cerrar'),
            ),
          ],
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Arregla los errores'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _limpiarFormulario() {
    _claveFormulario.currentState?.reset();
    _controladorCedula.clear();
    _controladorCorreo.clear();
    _controladorContrasena.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Formulario PUCETEC'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _limpiarFormulario,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _claveFormulario,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              
              const Text(
                'Ingresa tus datos',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),

              TextFormField(
                controller: _controladorCedula,
                decoration: const InputDecoration(
                  labelText: 'Cedula',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(10),
                ],
                validator: Validadores.validarCedula,
              ),
              const SizedBox(height: 24),

              TextFormField(
                controller: _controladorCorreo,
                decoration: const InputDecoration(
                  labelText: 'Correo',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.emailAddress,
                validator: Validadores.validarCorreo,
              ),
              const SizedBox(height: 24),

              TextFormField(
                controller: _controladorContrasena,
                decoration: InputDecoration(
                  labelText: 'Contraseña',
                  suffixIcon: IconButton(
                    icon: Icon(
                      _ocultarContrasena 
                        ? Icons.visibility_off 
                        : Icons.visibility,
                    ),
                    onPressed: () {
                      setState(() {
                        _ocultarContrasena = !_ocultarContrasena;
                      });
                    },
                  ),
                  border: const OutlineInputBorder(),
                  helperMaxLines: 2,
                ),
                obscureText: _ocultarContrasena,
                validator: Validadores.validarContrasena,
              ),
              const SizedBox(height: 32),

              ElevatedButton(
                onPressed: _enviarFormulario,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text(
                  'Validar',
                  style: TextStyle(fontSize: 16),
                ),
              ),
              
              const SizedBox(height: 16),

              OutlinedButton(
                onPressed: _limpiarFormulario,
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text(
                  'Borrar',
                  style: TextStyle(fontSize: 16),
                ),
              ),
              
              const SizedBox(height: 24),
              
            ],
          ),
        ),
      ),
    );
  }
}