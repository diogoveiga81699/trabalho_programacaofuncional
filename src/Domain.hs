module Domain where

import Model

--------------------------------------------------------------------------------
-- 1. Pesquisa e Filtros (Recursão e Pattern Matching)
--------------------------------------------------------------------------------

-- Pesquisa recursiva de um produto pelo seu ID
procurarPorId :: ID -> [Produto] -> Maybe Produto
procurarPorId _ [] = Nothing
procurarPorId targetId (p:ps)
  | prodId p == targetId = Just p
  | otherwise            = procurarPorId targetId ps

-- Filtragem recursiva de produtos por categoria
filtrarPorCategoria :: Categoria -> [Produto] -> [Produto]
filtrarPorCategoria _ [] = []
filtrarPorCategoria cat (p:ps)
  | prodCategoria p == cat = p : filtrarPorCategoria cat ps
  | otherwise              = filtrarPorCategoria cat ps

-- Listar produtos sem stock (stock == 0)
produtosEsgotados :: [Produto] -> [Produto]
produtosEsgotados [] = []
produtosEsgotados (p:ps)
  | prodStock p == 0 = p : produtosEsgotados ps
  | otherwise        = produtosEsgotados ps

--------------------------------------------------------------------------------
-- 2. Cálculos sobre o Inventário
--------------------------------------------------------------------------------

-- Calcular o valor total em dinheiro do inventário (Preco * Stock)
valorTotalInventario :: [Produto] -> Preco
valorTotalInventario [] = 0.0
valorTotalInventario (p:ps) = 
  (prodPreco p * fromIntegral (prodStock p)) + valorTotalInventario ps

--------------------------------------------------------------------------------
-- 3. Dados de Teste para Demonstrar na Aula (Fase 1)
--------------------------------------------------------------------------------

produtosExemplo :: [Produto]
produtosExemplo = 
  [ Produto 1 "Teclado Mecanico" Eletronica 59.90 15
  , Produto 2 "Rato Sem Fios" Eletronica 25.00 0
  , Produto 3 "T-Shirt Algodao" Vestuario 12.50 30
  , Produto 4 "Cafe Em Grao" Alimentacao 8.99 50
  ]