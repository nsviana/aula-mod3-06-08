import 'package:app/itemcarrinho.dart';
import 'package:flutter/material.dart';

class TelaCadastro extends StatelessWidget {
  const TelaCadastro({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const TelaCadastroPage(title: 'Flutter Demo Home Page'),
    );
  }
}

class TelaCadastroPage extends StatefulWidget {
  const TelaCadastroPage({super.key, required this.title});

  final String title;

  @override
  State<TelaCadastroPage> createState() => _TelaCadastroPageState();
}

class _TelaCadastroPageState extends State<TelaCadastroPage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  // Controller para cada um dos campos
  TextEditingController? nomeController = TextEditingController();
  TextEditingController? categoriaController = TextEditingController();
  TextEditingController? descricaoController = TextEditingController();
  TextEditingController? precoController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    dynamic telaAnterior = ModalRoute.of(context)!.settings.arguments;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Form(
        key: Key('Formulario2'),
        child: ListView(
          padding: const EdgeInsets.all(10.0),
          children: <Widget>[
            TextFormField(
              controller: nomeController,
              decoration: const InputDecoration(
                labelText: 'Nome',
                hintText: 'Nome do Produto',
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.black),
                ),
              ),
            ),
            TextFormField(
              controller: categoriaController,
              decoration: const InputDecoration(
                labelText: 'Categoria',
                hintText: 'Categoria do Produto',
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.black),
                ),
              ),
            ),
            TextFormField(
              controller: descricaoController,
              decoration: const InputDecoration(
                labelText: 'Descrição',
                hintText: 'Descrição do Produto',
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.black),
                ),
              ),
            ),
            TextFormField(
              controller: precoController,
              decoration: const InputDecoration(
                labelText: 'Preço',
                hintText: 'Preço do Produto',
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.black),
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                String imagem = "assets/item.png";
                if (categoriaController!.text.toLowerCase() == 'alimentacao') {
                  imagem = 'assets/alimentacao.png';
                }
                if (categoriaController!.text.toLowerCase() == 'eletronicos') {
                  imagem = 'assets/eletronicos.png';
                }
                if (categoriaController!.text.toLowerCase() == 'saude') {
                  imagem = 'assets/saude.png';
                }
                if (categoriaController!.text.toLowerCase() == 'vestuario') {
                  imagem = 'assets/vestuario.png';
                }

                ItemCarrinho contato = ItemCarrinho(
                    nomeController!.text,
                    categoriaController!.text,
                    descricaoController!.text,
                    precoController!.text,
                    imagem);
                carrinho.add(contato);
                telaAnterior.calculaTotal();
                telaAnterior.setState(() {});
                Navigator.pop(context);
              },
              child: const Text(
                "Salvar",
                style: TextStyle(fontSize: 20),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
