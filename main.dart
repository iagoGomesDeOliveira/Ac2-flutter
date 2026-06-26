import 'package:flutter/material.dart';
import 'widgets.dart';
 
void main() {
  runApp(const MyApp());
}
 
class MyApp extends StatelessWidget {
  const MyApp({super.key});
 
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MainApp(),
    );
  }
}
 
class MainApp extends StatefulWidget {
  const MainApp({super.key});
 
  @override
  State<MainApp> createState() => _locadoraGulous();
}
 
 
class _locadoraGulous extends State<MainApp>{
 
  String categoriaCliente = "";
  String dadosLocacao = "";
 
  String veiculo = "Economico";
  bool seguro = false;
  bool gps = false;
  double diasSlider = 1;
  int dias = 1;
  bool motorista = false;
 
  double valorBruto = 120;
  double desconto = 0;
  double valorFinal = 120;
 
  // fidelidade
  verificarFidelidade(){
    if (valorFinal>5000){
      return "Platinum";
    }
    else if(valorFinal>3000){
      return "Ouro";
    }
    else if(valorFinal>1000){
      return "Prata";
    }
    else{
      return "Bronze";
    }
  }
 
  // dados
  void atualizarDados(){
    setState(() {
      switch (veiculo) {
        case "Suv":
          valorBruto=180.00*dias;
          break;
        case "Luxo":
          valorBruto=300.00*dias;
          break;
        default:
          valorBruto=120.00*dias;
          break;
      }
      if (gps){
        valorBruto+=15*dias;
      }
      if (seguro){
        valorBruto+=40*dias;
      }
 
      if (motorista){
        valorBruto+=150;
      }
 
      if (dias>=15){
        desconto=15;
      }
      else if (dias>=7){
        desconto=5;
      }
      else{
        desconto=0;
      }
      valorFinal=valorBruto-valorBruto*(desconto/100);
      dadosLocacao = "Veiculo escolido: ${veiculo}";
      dadosLocacao+="\n Quantidade de dias: ${dias}";
      if (seguro){dadosLocacao+="\n Seguro: sim";}
      else{dadosLocacao+="\n Seguro: não";}
      if (gps){dadosLocacao+="\n GPS: sim";}
      else{dadosLocacao+="\n GPS: não";}
      if (motorista){dadosLocacao+="\n Motorista adicional: sim";}
      else{dadosLocacao+="\n Motorista adicional: não";}
      dadosLocacao+="\nValor bruto: ${valorBruto}";
      dadosLocacao+="\nValor final: ${valorFinal}";
      dadosLocacao+="\nDesconto: ${desconto}%";
     
    });
  }
 
  // Escolha de veículo
 
 
  void alterarVeiculo(valor){
    setState(() {
      veiculo=valor;
      atualizarDados();
    });
 
  }
 
  // Seguro
 
  void addSeguro(val){
    setState(() {
      seguro=val;
      atualizarDados();
    });
  }
 
  // GPS
 
  void addGps(val){
    setState(() {
      gps=val;
      atualizarDados();
    });
  }
 
  // Motorista
 
  void addMotorista(val){
    setState(() {
      motorista=val;
      atualizarDados();
    });
  }
 
  // Dias
 
  void alterarDias(val){
    setState(() {
      diasSlider=val;
      dias=val.toInt();
      atualizarDados();
    });
  }
 
  // Confirmar compra
  void Confirmar(){
    print('a');
  }
 
  //snackBar
  void mostrarToast(String msg){
      ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        duration: const Duration(seconds: 5),
      ),
    );
  }
 
  //alert
  void telaDeConfirmacao() {
    atualizarDados();
    showDialog(
      context: context,
      builder: (BuildContext contextDialog) {
        return AlertDialog(
          title: Text("Cliente: ${verificarFidelidade()}"),
          content: Text(dadosLocacao),
          actions: [
            TextButton(
              onPressed: () {
                mostrarToast("Reserva realizada com sucesso!");
                Navigator.of(contextDialog).pop();
              },
              child: const Text("Confirmar reserva"),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(contextDialog).pop();
              },
              child: const Text("Cancelar"),
            ),
          ],
        );
      },
    );
  }
 
  @override
   
@override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Gulous locadora',
          style: TextStyle(color: Colors.white, fontSize: 35),
        ),
        backgroundColor: Colors.black,
      ),
 
 
        body: Padding(
          padding: EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
 
              SizedBox(height: 50,),
              Text("Escolha o veiculo"),
              customSegment(fun: alterarVeiculo, selection: veiculo, elementos: [
                  ButtonSegment(value:'Economico', label: Text('Carro Econômico')),
                  ButtonSegment(value:'Suv', label: Text('SUV')),
                  ButtonSegment(value:'Luxo', label: Text('Carro de Luxo')),
                ]),
               
              SizedBox(height: 50,),
              Row(children: [
                 Text("Adicionar seguro"),
              customCheckbox(fun: addSeguro,valor: seguro,),
 
              SizedBox(width: 50,),
              Text("Adicionar GPS"),
              customCheckbox(fun: addGps,valor: gps,),
 
              SizedBox(width: 50,),
              Text("Motorista adicional"),
              customSwitch(fun: addMotorista, valor: motorista),

              ],),
           
              SizedBox(height: 50,),
              Text("Quantidade de dias que ira usar:  ${dias}"),
              customSlider(fun: alterarDias, valor: diasSlider, min: 1, max: 30),
 
              SizedBox(height: 50,),
              
              Text("Valor:  ${valorFinal}",style: TextStyle(fontSize: 20),),
              IconButton(
              onPressed:telaDeConfirmacao,
              icon: Icon(Icons.shopping_bag),
              color: Colors.black,
              tooltip: "Finalizar compra",
              iconSize: 50,
              ),
            ],
          ),
          ),
    );
  }
}