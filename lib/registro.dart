import 'package:flutter/material.dart';

import 'main.dart';

class Registro extends StatefulWidget {
  @override
  _RegistroState createState() => _RegistroState();
}

class _RegistroState extends State<Registro> {
  final TextEditingController userCtrl = TextEditingController();
  final TextEditingController emailCtrl = TextEditingController();
  final TextEditingController passCtrl = TextEditingController();
  final TextEditingController confirmPassCtrl = TextEditingController();

  void registrarUsuario() {
    if (passCtrl.text == confirmPassCtrl.text && emailCtrl.text.isNotEmpty) {
      LocalStorage.usuarios.add({
        "usuario": userCtrl.text,
        "correo": emailCtrl.text,
        "password": passCtrl.text
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("¡Registro exitoso!"), backgroundColor: Colors.green),
      );
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Las contraseñas no coinciden"), backgroundColor: Colors.red),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Crear Cuenta"), backgroundColor: Colors.purple),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextField(controller: userCtrl, decoration: InputDecoration(labelText: "Nombre de usuario")),
              TextField(controller: emailCtrl, decoration: InputDecoration(labelText: "Correo electrónico")),
              TextField(controller: passCtrl, decoration: InputDecoration(labelText: "Contraseña"), obscureText: true),
              TextField(controller: confirmPassCtrl, decoration: InputDecoration(labelText: "Confirmar contraseña"), obscureText: true),
              SizedBox(height: 30),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  minimumSize: Size(double.infinity, 50),
                ),
                onPressed: registrarUsuario,
                child: Text("Registrarse", style: TextStyle(color: Colors.white)),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text("¿Ya tienes cuenta? Inicia Sesión", style: TextStyle(color: Colors.purple)),
              )
            ],
          ),
        ),
      ),
    );
  }
}