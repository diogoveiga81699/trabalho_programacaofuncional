module Domain where

import Data.List (find, sortOn)
import Model

-- ==========================================
-- 1. PESQUISA SEGURA (Maybe + HOF)
-- ==========================================

-- Procura um produto pelo ID utilizando a função de ordem superior 'find'
procurarPorId :: Int -> Inventario -> Maybe Produto
procurarPorId pid = find (\p -> prodId p == pid)

-- ==========================================
-- 2. FILTRAGEM E COMPOSIÇÃO (.)
-- ==========================================

-- Filtra os produtos pertencentes a uma determinada categoria
filtrarPorCategoria :: Categoria -> Inventario -> Inventario
filtrarPorCategoria cat = filter ((== cat) . prodCategoria)

-- Devolve todos os produtos com stock igual a zero
produtosEsgotados :: Inventario -> Inventario
produtosEsgotados = filter ((== 0) . prodStock)

-- Pipeline com composição: filtra por categoria e extrai apenas os nomes
nomesPorCategoria :: Categoria -> Inventario -> [String]
nomesPorCategoria cat = map prodNome . filtrarPorCategoria cat

-- ==========================================
-- 3. FOLDS E TRANSFORMAÇÕES COM MAP
-- ==========================================

-- Calcula o valor financeiro total do inventário usando foldr
valorTotalInventario :: Inventario -> Double
valorTotalInventario = foldr (\p acc -> prodPreco p * fromIntegral (prodStock p) + acc) 0.0

-- Calcula o número total de unidades físicas em armazém
totalUnidadesStock :: Inventario -> Int
totalUnidadesStock = foldr (\p acc -> prodStock p + acc) 0

-- Aplica um desconto percentual apenas aos produtos de uma categoria específica
aplicarDescontoCategoria :: Categoria -> Double -> Inventario -> Inventario
aplicarDescontoCategoria cat percentagem = map aplicar
  where
    fator = 1.0 - (percentagem / 100.0)
    aplicar p
      | prodCategoria p == cat = p { prodPreco = prodPreco p * fator }
      | otherwise              = p

-- ==========================================
-- 4. TRATAMENTO DE ERROS EXPLÍCITO (Either)
-- ==========================================

-- Valida a quantidade, verifica se o produto existe e atualiza o stock
registarSaidaStock :: Int -> Int -> Inventario -> Either String Inventario
registarSaidaStock pid qtd inv
  | qtd <= 0  = Left "Erro: A quantidade a vender deve ser maior que zero."
  | otherwise = case procurarPorId pid inv of
      Nothing -> Left ("Erro: Produto com ID " ++ show pid ++ " nao encontrado.")
      Just p
        | prodStock p < qtd -> Left ("Erro: Stock insuficiente para '" ++ prodNome p ++ "' (disponivel: " ++ show (prodStock p) ++ ").")
        | otherwise         -> Right (map atualizar inv)
  where
    atualizar prod
      | prodId prod == pid = prod { prodStock = prodStock prod - qtd }
      | otherwise          = prod

-- Processa uma venda completa com múltiplos itens
-- Se um item falhar, toda a venda é cancelada e devolve o erro correspondente
processarVenda :: Venda -> Inventario -> Either String Inventario
processarVenda (Venda _ []) inv = Right inv
processarVenda (Venda vid (item:resto)) inv =
  case registarSaidaStock (itemProdId item) (itemQuantidade item) inv of
    Left erro      -> Left erro
    Right invAtual -> processarVenda (Venda vid resto) invAtual

-- ==========================================
-- 5. ESTATÍSTICAS E RANKINGS (Composição)
-- ==========================================

-- Devolve os N produtos mais caros do inventário
topProdutosMaisCaros :: Int -> Inventario -> Inventario
topProdutosMaisCaros n = take n . reverse . sortOn prodPreco