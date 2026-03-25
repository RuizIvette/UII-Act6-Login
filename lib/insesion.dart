import 'package:flutter/material.dart';
import 'package:myapp/main.dart';
import 'package:myapp/registro.dart';

class InSesion extends StatefulWidget {
  @override
  _InSesionState createState() => _InSesionState();
}

class _InSesionState extends State<InSesion> {
  final TextEditingController emailCtrl = TextEditingController();
  final TextEditingController passCtrl = TextEditingController();

  void login() {
    bool encontrado = false;
    for (var u in LocalStorage.usuarios) {
      if (u['correo'] == emailCtrl.text && u['password'] == passCtrl.text) {
        encontrado = true;
        break;
      }
    }

    if (encontrado) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Bienvenido a Juguetería Ivette"), backgroundColor: Colors.purple),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Correo o contraseña incorrectos"), backgroundColor: Colors.red),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Iniciar Sesión"), backgroundColor: Colors.purple),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.lock_outline, size: 80, color: Colors.purple),
            TextField(controller: emailCtrl, decoration: InputDecoration(labelText: "Correo electrónico")),
            TextField(controller: passCtrl, decoration: InputDecoration(labelText: "Contraseña"), obscureText: true),
            SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                minimumSize: Size(double.infinity, 50),
              ),
              onPressed: login,
              child: Text("Iniciar Sesión", style: TextStyle(color: Colors.white)),
            ),
            TextButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => Registro())),
              child: Text("¿No tienes cuenta? Regístrate", style: TextStyle(color: Colors.purple)),
            )
          ],
        ),
      ),
    );
  }
}