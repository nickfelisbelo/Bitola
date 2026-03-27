import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _AppState();
}

class _AppState extends State<Home> {
  double distancia = 0.0;
  double corrente = 0.0;
  double tensao110 = 0;
  double tensao220 = 0.0;
  String resultado = "";

  void calcular() {
    tensao110 = (2 * corrente * distancia) / 294.64;
    tensao220 = (2 * corrente * distancia) / 510.4;
    resultado =
        "A bitola recomendada para Tensão 127V é : ${tensao110.toStringAsFixed(2)}\nA bitola recomendada para Tensão 220V é :  ${tensao220.toStringAsFixed(2)}";
  }

  void alert(BuildContext context, String msg) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Resultado"),
          content: Text(msg),
          actions: [
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text("Ok"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "Calculadora de Bitola",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color.fromARGB(255, 123, 1, 1),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 20.0,
            children: [
              Text(
                "Distancia em metros:",
                style: TextStyle(
                  fontSize: 18.0,
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 123, 1, 1),
                ),
              ),
              TextField(
                decoration: InputDecoration(
                  labelText: "Digite a distancia em metros",
                  labelStyle: TextStyle(
                    color: const Color.fromARGB(255, 123, 1, 1),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.0),
                    borderSide: BorderSide(
                      color: const Color.fromARGB(255, 123, 1, 1),
                      width: 1.0, // Espessura
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.0),
                    borderSide: BorderSide(
                      color: const Color.fromARGB(255, 123, 1, 1),
                      width: 1.0,
                    ),
                  ),
                ),
                onChanged: (value) {
                  distancia = double.parse(value);
                },
              ),
              Text(
                "Corrente:",
                style: TextStyle(
                  fontSize: 18.0,
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 123, 1, 1),
                ),
              ),
              TextField(
                decoration: InputDecoration(
                  labelText: "Digite a corrente em Amperes",
                  labelStyle: TextStyle(
                    color: const Color.fromARGB(255, 123, 1, 1),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.0),
                    borderSide: BorderSide(
                      color: const Color.fromARGB(255, 123, 1, 1),
                      width: 1.0, // Espessura
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.0),
                    borderSide: BorderSide(
                      color: const Color.fromARGB(255, 123, 1, 1),
                      width: 1.0,
                    ),
                  ),
                ),
                onChanged: (value) {
                  corrente = double.parse(value);
                },
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 123, 1, 1),
                ),
                onPressed: () {
                  calcular();
                  alert(
                    context,
                    "A bitola recomendada para Tensão 127V é : ${tensao110.toStringAsFixed(2)}\nA bitola recomendada para Tensão 220V é : ${tensao220.toStringAsFixed(2)}",
                  );
                },
                child: Text("Calcular", style: TextStyle(color: Colors.white)),
              ),
              Center(
                child: Text(
                  resultado,
                  style: TextStyle(color: const Color.fromARGB(255, 123, 1, 1)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
