import 'package:app/itemcarrinho.dart';
import 'package:app/telacadastro.dart';
import 'package:app/telaedicao.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lista de Compras',
      initialRoute: '/',
      debugShowCheckedModeBanner: false,
      routes: {
        // Associa e rota '/' ao Widget PrimeiraTela
        '/': (context) => const MyHomePage(title: 'Lista de Compra'),
        // Associa a rota "/segunda" ao Widget SegundaTela
        '/telacadastro': (context) =>
            const TelaCadastroPage(title: 'Inserir Novo Item'),
        '/telaedicao': (context) => const TelaEdicaoPage(title: 'Editar Item'),
      },
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
        useMaterial3: true,
      ),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  double _counter = 0;

  ItemCarrinho? itemEdit;

  void _incrementCounter() {
    setState(() {});
    Navigator.pushNamed(context, '/telacadastro', arguments: this);
  }

  void calculaTotal() {
    _counter = 0;
    for (var item in carrinho) {
      _counter = _counter + double.parse(item.preco!);
    }
    setState(() {});
  }

  void _editItem(ItemCarrinho item) {
    itemEdit = item;
    Navigator.pushNamed(context, '/telaedicao', arguments: this);
  }

  void _excluir(ItemCarrinho item) {
    carrinho.remove(item);
    calculaTotal();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: carrinho.isEmpty
          ? const Center(
              child: Text('Seu Carrinho de Compras está vazio!'),
            )
          : ListView.builder(
              itemCount: carrinho.length,
              itemBuilder: (context, index) {
                return Card(
                  elevation: 5,
                  child: Container(
                    width: 400,
                    height: 110,
                    color: Colors.transparent,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                          width: 100,
                          height: 110,
                          color: Colors.transparent,
                          child: Image.asset('${carrinho[index].foto}'),
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(25, 5, 5, 5),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                '${carrinho[index].nome}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                ),
                              ),
                              Text('${carrinho[index].categoria}'),
                              Text('${carrinho[index].descricao}'),
                              Text('${carrinho[index].preco}'),
                            ],
                          ),
                        ),
                        GestureDetector(
                          onTap: () => _excluir(carrinho[index]),
                          child: const Icon(
                            Icons.delete,
                            size: 25,
                          ),
                        ),
                        const SizedBox(
                          width: 25,
                        ),
                        GestureDetector(
                          onTap: () => _editItem(carrinho[index]),
                          child: const Icon(
                            Icons.edit,
                            size: 25,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            foregroundColor: Colors.white,
            backgroundColor: Colors.blue,
            onPressed: () => {},
            tooltip: 'Total',
            child: Text('$_counter'),
            heroTag: 'Btn1',
          ),
          const SizedBox(
            width: 20,
          ),
          FloatingActionButton(
            foregroundColor: Colors.white,
            backgroundColor: Colors.blue,
            onPressed: _incrementCounter,
            tooltip: 'Increment',
            child: const Icon(Icons.shopping_cart),
            heroTag: 'Btn2',
          ),
        ],
      ),
    );
  }
}
