module Tests where

import Model
import Domain

-- Conjunto de dados de demonstração
inventarioTeste :: Inventario
inventarioTeste =
  [ Produto 1 "Portatil ASUS"  Eletronica  950.0 5
  , Produto 2 "Rato Sem Fios"  Eletronica  25.0  0
  , Produto 3 "T-Shirt Branca" Vestuario   15.0  20
  , Produto 4 "Cafe Grao 1kg"  Alimentacao 12.5  8
  , Produto 5 "Monitor 27 pol" Eletronica  300.0 3
  ]

-- ==========================================
-- CASOS NORMAIS
-- ==========================================

-- Venda válida com 2 produtos diferentes (deve devolver Right com stocks atualizados)
testeVendaValida :: Either String Inventario
testeVendaValida = processarVenda (Venda 101 [ItemVenda 1 2, ItemVenda 3 5]) inventarioTeste

-- Aplicação de 10% de desconto na categoria Eletronica
testeDescontoEletronica :: Inventario
testeDescontoEletronica = aplicarDescontoCategoria Eletronica 10.0 inventarioTeste

-- Top 2 produtos mais caros
testeTop2Caros :: Inventario
testeTop2Caros = topProdutosMaisCaros 2 inventarioTeste

-- ==========================================
-- CASOS DE ERRO (Tratamento com Either)
-- ==========================================

-- Erro 1: Tentar vender mais unidades do que existem em stock
testeStockInsuficiente :: Either String Inventario
testeStockInsuficiente = registarSaidaStock 1 10 inventarioTeste

-- Erro 2: Tentar vender um produto cujo ID não existe
testeProdutoInexistente :: Either String Inventario
testeProdutoInexistente = registarSaidaStock 99 1 inventarioTeste

-- Erro 3: Tentar vender quantidade negativa ou zero
testeQuantidadeInvalida :: Either String Inventario
testeQuantidadeInvalida = registarSaidaStock 3 0 inventarioTeste

-- ==========================================
-- CASOS LIMITE
-- ==========================================

-- Valor total de um inventário vazio (deve devolver 0.0)
testeInventarioVazio :: Double
testeInventarioVazio = valorTotalInventario []

-- Procurar produto num inventário vazio (deve devolver Nothing)
testeProcuraVazia :: Maybe Produto
<<<<<<< HEAD
testeProcuraVazia = procurarPorId 1 []
=======
testeProcuraVazia = procurarPorId 1 []

-- ==========================================
-- TESTES ADICIONAIS (Stock e Agregações)
-- ==========================================

testeProdutosEsgotados :: Inventario
testeProdutosEsgotados = produtosEsgotados inventarioTeste

testeTotalUnidades :: Int
testeTotalUnidades = totalUnidadesStock inventarioTeste

testeNomesEletronica :: [String]
testeNomesEletronica = nomesPorCategoria Eletronica inventarioTeste
