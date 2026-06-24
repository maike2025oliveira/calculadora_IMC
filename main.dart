import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      home: home(),
      debugShowCheckedModeBanner: false,
    ),
  );
}

class home extends StatefulWidget {
  const home({super.key});

  @override
  State<home> createState() => _homeState();
}

class _homeState extends State<home> {
  TextEditingController weigetController = TextEditingController();
  TextEditingController heigetController = TextEditingController();

  String _infoText = "Informe seus Dados";

  void _resetFields() {
    weigetController.text = "";
    heigetController.text = "";
    setState(() {
    _infoText = "Informe seus Dados";
    });
  }

  void _calcular (){
    setState(() {
      double weight = double.parse(weigetController.text);
      double height = double.parse(heigetController.text) / 100;
      double IMC = weight / (height * height);
      if(IMC < 18.6){
        _infoText = "Abaixo do Peso (${IMC.toStringAsPrecision(4)})";
      }else if(IMC >= 18.6 && IMC < 24.9){
        _infoText = "Peso Ideal (${IMC.toStringAsPrecision(4)})";
      }else if(IMC >= 24.9 && IMC < 29.9){
         _infoText = "Levemente acima do Peso (${IMC.toStringAsPrecision(4)})";
      }else if (IMC >= 29.9 && IMC < 34.9){
         _infoText = "Obesidade grau 1 (${IMC.toStringAsPrecision(4)})";
      }else if(IMC >= 24.9 && IMC < 39.9){
         _infoText = "Obesidade grau 2 (${IMC.toStringAsPrecision(4)})";
      }else if(IMC >= 40.0){
         _infoText = "Obesidade grau 3 (${IMC.toStringAsPrecision(4)})";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Calculadora IMC"),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 5, 136, 243),
        actions: <Widget>[
          IconButton(
           icon: Icon(Icons.refresh),
            onPressed: _resetFields,
          ),
        ],
      ),
      backgroundColor: Color.fromARGB(255, 195, 0, 255),
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(10.0, 0.0, 10.0, 0.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Icon(Icons.person_outline_sharp, size: 100.0, color: Colors.blue),
            TextField(
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                  labelText: "Peso (kg)",
                  labelStyle: TextStyle(color: Colors.black)),
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.black, fontSize: 18.0),
              controller: weigetController,
            ),
            TextField(
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                  labelText: "Altura (cm)",
                  labelStyle: TextStyle(color: Colors.black)),
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.black, fontSize: 18.0),
              controller: heigetController,
            ),
            Padding(
              padding: EdgeInsets.only(top: 10.0, bottom: 10.0),
              child: Container(
                height: 40.0,
                child: ElevatedButton(
                  onPressed: _calcular,
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                  child: Text(
                    'Calcular',
                    style: TextStyle(color: Colors.white, fontSize: 25.0),
                  ),
                ),
              ),
            ),
            Text(_infoText,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.blue,
                  fontSize: 22.0,
                )),
          ],
        ),
      ),
    );
  }
}
