  module Model where

type ID = Int
type Preco = Double

-- Categorias de produtos disponíveis na loja
data Categoria = Eletronica | Vestuario | Alimentacao | Casa
  deriving (Show, Eq)

-- Entidade Produto (Record syntax)
data Produto = Produto
  { prodId        :: ID
  , prodNome      :: String
  , prodCategoria :: Categoria
  , prodPreco     :: Preco
  , prodStock     :: Int
  } deriving (Show, Eq)

-- Entidade Item de Venda
data ItemVenda = ItemVenda
  { itemProduto    :: Produto
  , itemQuantidade :: Int
  } deriving (Show, Eq)

-- Entidade Venda / Encomenda
data Venda = Venda
  { vendaId    :: ID
  , vendaItens :: [ItemVenda]
  } deriving (Show, Eq)   