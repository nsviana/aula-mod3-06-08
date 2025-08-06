class ItemCarrinho {
  String? nome;
  String? categoria;
  String? descricao;
  String? preco;
  String? foto;---

  ItemCarrinho(
    this.nome,
    this.categoria,
    this.descricao,
    this.preco,
    this.foto,
  );
}

/// Categorias de Protutos:
/// 1. Alimentacao
/// 2. Saúde
/// 3. Vestuário
/// 4. Eletrônicos
/// A fazer:
///   -- Mostrar valor total dos itens do carrinho
///   -- Tela para edição dos itens do carrinho
///   -- Botão para edição (no card)
///   -- Botão para exclusão de cada item individual
///   -- Botão para a exclusão da lista toda (FloatingActionButton)

List<ItemCarrinho> carrinho = [];
