import 'package:flutter/material.dart';
import 'package:myapp/insesion.dart';
import 'package:myapp/registro.dart';

// Simulación de Local Storage (Base de datos temporal en memoria)
class LocalStorage {
  static List<Map<String, String>> usuarios = [];
}

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Juguetería Ivette',
    theme: ThemeData(
      primarySwatch: Colors.purple,
      hintColor: Colors.amber,
    ),
    home: PantallaPrincipal(),
  ));
}

class PantallaPrincipal extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.purple[50],
      body: Center(
        child: Container(
          padding: EdgeInsets.all(30),
          margin: EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(color: Colors.black12, blurRadius: 10, spreadRadius: 5)
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.toys, color: Colors.purple, size: 40),
                  SizedBox(width: 10),
                  Text(
                    "Juguetería Ivette",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.purple[800],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 40),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  minimumSize: Size(double.infinity, 50),
                ),
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => InSesion())),
                child: Text("Iniciar Sesión", style: TextStyle(color: Colors.white, fontSize: 18)),
              ),
              SizedBox(height: 15),
              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Colors.purple),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  minimumSize: Size(double.infinity, 50),
                ),
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => Registro())),
                child: Text("Registrarse", style: TextStyle(color: Colors.purple, fontSize: 18)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}