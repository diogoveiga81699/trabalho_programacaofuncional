# Sistema de Gestão de Inventário e Vendas (Haskell)

**Unidade Curricular:** Programação Funcional  
**Grupo:** PL03GR10  
**Estudantes:**
* Diogo Veiga (`al81699`)
* Tiago Teixeira (`al2025166470`)

---

## Evolução do Projeto — Fase 2 (Lógica Funcional e Transformação de Dados)

Na segunda fase, o núcleo da aplicação evoluiu para uma abordagem funcional idiomática, substituindo recursão explícita sobre listas por funções de ordem superior, pipelines de transformação e tratamento explícito de erros.

### Principais Implementações da Fase 2:
1. **Modelação de Vendas (`src/Model.hs`):** Adição dos tipos `ItemVenda`, `Venda` e do sinónimo `Inventario`.
2. **Funções de Ordem Superior e Pipelines (`src/Domain.hs`):**
   * Utilização de `filter`, `map` e `find` para filtragem e pesquisa de artigos.
   * Uso de `foldr` para agregação de valores (`valorTotalInventario` e `totalUnidadesStock`).
   * Composição funcional (`.`) em funções como `nomesPorCategoria` e `topProdutosMaisCaros`.
3. **Tratamento de Erros Explícito (`Either`):**
   * Implementação de `registarSaidaStock` e `processarVenda` devolvendo `Either String Inventario`, garantindo mensagens claras em caso de stock insuficiente, quantidade inválida ou produto inexistente.
4. **Suite de Testes (`test/Tests.hs`):**
   * Cenários cobrindo casos normais, casos limite (listas vazias) e situações de erro.

---

## Estrutura do Projeto

```text
trabalho_programacaofuncional/
├── src/
│   ├── Model.hs      # Definição dos tipos algébricos e records
│   └── Domain.hs     # Regras de negócio, HOFs, composição e validações Either
├── test/
│   └── Tests.hs      # Dados de demonstração e casos de teste
└── README.md         # Documentação do projeto