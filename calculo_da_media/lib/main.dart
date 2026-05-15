import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() => runApp(const MaterialApp(home: AtividadeEscolar()));

class AtividadeEscolar extends StatefulWidget {
  const AtividadeEscolar({super.key});

  @override
  State<AtividadeEscolar> createState() => _AtividadeEscolarState();
}

class _AtividadeEscolarState extends State<AtividadeEscolar> {
  // Controladores para os campos de notas
  final List<TextEditingController> _controllers = 
      List.generate(4, (_) => TextEditingController());
  
  final _formKey = GlobalKey<FormState>();
  String _resultado = "";

  void _calcularMedia() {
    // Validação: Não permite calcular se estiver vazio
    if (_formKey.currentState!.validate()) {
      double soma = 0;
      for (var controller in _controllers) {
        soma += double.parse(controller.text.replaceFirst(',', '.'));
      }
      
      double media = soma / 4;
      String mencao = "";

      // Lógica baseada nos critérios da imagem
      if (media > 9) {
        mencao = "Aprovado com nota MB";
      } else if (media >= 7 && media <= 8.9) {
        mencao = "Aprovado com nota B";
      } else if (media >= 5 && media <= 6.9) {
        mencao = "Aprovado com nota R";
      } else if (media < 5) {
        mencao = "I";
      } else {
        mencao = "Nota fora do intervalo padrão";
      }

      setState(() {
        _resultado = "Média: ${media.toStringAsFixed(1)}\nResultado: $mencao";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Calculadora de Notas")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // Gerar 4 campos de entrada
              ...List.generate(4, (index) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: TextFormField(
                  controller: _controllers[index],
                  decoration: InputDecoration(labelText: "Nota do ${index + 1}º Bimestre"),
                  // 1º Requisito: Apenas números e decimais (impede texto)
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'^\d*[.,]?\d*'))
                  ],
                  // 1º Requisito: Validar se está vazio
                  validator: (value) => 
                      (value == null || value.isEmpty) ? "Campo obrigatório" : null,
                ),
              )),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _calcularMedia, 
                child: const Text("Calcular Resultado"),
              ),
              const SizedBox(height: 20),
              Text(_resultado, 
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


