module Model where

-- Categorias possíveis dos produtos
data Categoria
  = Eletronica
  | Vestuario
  | Alimentacao
  | Outro
  deriving (Show, Eq)

-- Estrutura principal de um produto em inventário
data Produto = Produto
  { prodId        :: Int
  , prodNome      :: String
  , prodCategoria :: Categoria
  , prodPreco     :: Double
  , prodStock     :: Int
  } deriving (Show, Eq)

-- Representação de um item numa venda
data ItemVenda = ItemVenda
  { itemProdId     :: Int
  , itemQuantidade :: Int
  } deriving (Show, Eq)

-- Representação de uma venda completa
data Venda = Venda
  { vendaId    :: Int
  , vendaItens :: [ItemVenda]
  } deriving (Show, Eq)

-- Sinónimo de tipo para tornar as assinaturas mais legíveis
type Inventario = [Produto]