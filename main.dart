import 'dart:io';


enum Simbolo { Soma, Subtracao, Multiplicacao, Divisao}

class Sinal{
  String sinal;
  Simbolo simbolo;

  Sinal({required this.sinal, required this.simbolo});
}

class Operador{
  num v1 = 0;
  num v2 = 0;

  void _setV1(num value){
    v1 = value;
  }

  void _setV2(num value){
    v2 = value;
  }

  num _getV1(){
    return this.v1;
  }

  num _getV2(){
    return this.v2;
  }

  num _somar(){
    return v1 + v2;
  }
  num _subtrair(){
    return v1 - v2;
  }

  num _dividir(){
    if (v2 == 0){
      throw Exception("Não se pode dividir por 0");
    }
    return v1/v2;
  }

  num _multiplicar(){
    return v1 * v2;
  }
}


class Calculadora{
  Operador operador = new Operador();
  List<Sinal> operacoes = 
  [
    Sinal(sinal: "+", simbolo: Simbolo.Soma),
    Sinal(sinal: "-", simbolo: Simbolo.Subtracao),
    Sinal(sinal: "*", simbolo: Simbolo.Multiplicacao),
    Sinal(sinal: "/", simbolo: Simbolo.Divisao),

  ];

  Calculadora(){
    _init();
  }


  void _init(){
    print(" === CALCULADORA ===");

    while(true){
      print("Escolha um dos operadores abaixo:");
      _printOperacoes();
      String? input = stdin.readLineSync();
      Sinal? action = _parseSimbolo(input);
      if(action == null){
        print("Operador inválido"); 
        continue;
      }
      
      operador._setV1(_readValue("Insira o primeiro valor"));
      operador._setV2(_readValue("Insira o primeiro valor"));
      try{
        _calcular(input!);

      }catch(e){
        print("Erro: ${e}");
      }
    }
  }

  void _printOperacoes(){
    for (var s in operacoes) {
      print("Operador: ${s.sinal} (${s.simbolo.name})");
    }
  }

  Sinal? _parseSimbolo(String? input){
    for(var op in operacoes){
      if(op.sinal == input) return op;
    }
    return null;
  }

  num _readValue(String label){
    while(true){
      stdout.write("${label}: ");
      String? input = stdin.readLineSync();

      if(!_validateValue(input)){
        print("Por favor, insira um numero");
        continue;
      } 

      return num.parse(input!); // operador [var]! garante ao dart que este valor ja não é mais null
     
    }
  }

  bool _validateValue(String? value){
    if(value == null) return false;
    return num.tryParse(value) != null;
  }


  void _calcular(String action){
    switch(action){
      case '+':
        print("${operador._getV1()} ${action} ${operador._getV2()} = ${operador._somar()}");
        break;
      case '-':
          print("${operador._getV1()} ${action} ${operador._getV2()} = ${operador._subtrair()}");
        break;
      case '*':
          print("${operador._getV1()} ${action} ${operador._getV2()} = ${operador._multiplicar()}");
        break;
      case '/':
          print("${operador._getV1()} ${action} ${operador._getV2()} = ${operador._dividir()}");
        break;
      default:
        print("Operador não reconhecido");
        break;
    }
  }

}


void main(){
  Calculadora app = new Calculadora();
}