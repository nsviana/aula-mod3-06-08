import 'package:app/itemcarrinho.dart';
import 'package:flutter/material.dart';

class TelaEdicao extends StatelessWidget {
  const TelaEdicao({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const TelaEdicaoPage(title: 'Flutter Demo Home Page'),
    );
  }
}

class TelaEdicaoPage extends StatefulWidget {
  const TelaEdicaoPage({super.key, required this.title});

  final String title;

  @override
  State<TelaEdicaoPage> createState() => _TelaEdicaoPageState();
}

class _TelaEdicaoPageState extends State<TelaEdicaoPage> {
  // Controller para cada um dos campos
  TextEditingController? nomeController = TextEditingController();
  TextEditingController? categoriaController = TextEditingController();
  TextEditingController? descricaoController = TextEditingController();
  TextEditingController? precoController = TextEditingController();
  var telaAnterior;
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      telaAnterior = ModalRoute.of(context)!.settings.arguments;
      nomeController!.text = telaAnterior.itemEdit!.nome!;
      categoriaController!.text = telaAnterior.itemEdit!.categoria!;
      descricaoController!.text = telaAnterior.itemEdit!.descricao!;
      precoController!.text = telaAnterior.itemEdit!.preco!;
    });
  }

  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    //final telaAnterior = ModalRoute.of(context)!.settings.arguments;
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

                telaAnterior.itemEdit!.nome = nomeController!.text;
                telaAnterior.itemEdit!.categoria = categoriaController!.text;
                telaAnterior.itemEdit!.descricao = descricaoController!.text;
                telaAnterior.itemEdit!.preco = precoController!.text;
                telaAnterior.itemEdit!.foto = imagem;

                int posicao = carrinho.indexOf(telaAnterior.itemEdit!);
                carrinho[posicao] = telaAnterior.itemEdit!;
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
