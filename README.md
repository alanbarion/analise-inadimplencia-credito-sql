# Análise de Inadimplência de Crédito com SQL (BigQuery)

Projeto de análise exploratória de dados utilizando **SQL no Google BigQuery**, com foco em identificar padrões de inadimplência em uma carteira de crédito, segmentando por perfil de cliente, finalidade do empréstimo e grau de risco.

---

# Objetivo

Aplicar consultas SQL (agregações, `CASE WHEN`, funções de janela e CTEs) para responder perguntas de negócio reais sobre risco de crédito — tema diretamente relacionado à minha experiência profissional em operações financeiras e crédito.

---

##  Tecnologias Utilizadas

| Ferramenta | Uso |
|---|---|
| Google BigQuery | Armazenamento e execução das queries SQL |
| SQL | Exploração, agregação e segmentação dos dados |


# Fonte e Obtenção dos Dados

Os dados utilizados não estão incluídos neste repositório (dataset de terceiros, disponível publicamente no Kaggle). Para reproduzir as análises:

1. Baixe o dataset original em: [Credit Risk Dataset — Kaggle](https://www.kaggle.com/datasets/laotse/credit-risk-dataset)
2. Suba o arquivo CSV no BigQuery, criando uma tabela com o nome `emprestimos` dentro de um dataset
3. Ajuste o caminho `analise-credito.credito_risco.emprestimos` nas queries para o ID do seu próprio projeto no BigQuery

A base contém **32.581 registros** de empréstimos, com informações sobre idade, renda, tipo de moradia, finalidade do crédito, grau de risco, histórico de default e status final do empréstimo (`loan_status`: 0 = adimplente, 1 = inadimplente).


# Estrutura do Projeto

```
analise-inadimplencia-credito-sql/
│
├── queries/
│   ├── 01_exploracao_inicial.sql
│   ├── 02_distribuicao_inadimplencia.sql
│   ├── 03_inadimplencia_por_finalidade.sql
│   ├── 04_inadimplencia_por_moradia.sql
│   ├── 05_inadimplencia_por_grau_credito.sql
│   ├── 06_inadimplencia_por_faixa_renda.sql
│   ├── 07_cte_grau_e_finalidade.sql
│   └── 08_historico_default_anterior.sql
└── README.md
```

---

# Principais Análises e Insights

## 1. Distribuição geral
A base é desbalanceada: **78,18%** dos contratos são adimplentes e **21,82%** são inadimplentes — padrão comum em dados de risco de crédito.

## 2. Finalidade do empréstimo
**MEDICAL** e **DEBTCONSOLIDATION** concentram as maiores taxas absolutas de inadimplência, refletindo situações de pressão financeira do cliente.

## 3. Tipo de moradia
Clientes que moram de **aluguel** concentram a maior parte dos inadimplentes (5.192 de 16.446 contratos), enquanto clientes com **imóvel próprio** apresentam inadimplência bem mais baixa.

## 4. Grau de crédito
Validação clara do modelo de risco: quanto pior o grau de crédito (A → G), maior a proporção de inadimplência. O grau **G** chega a quase 100% de inadimplência.

## 5. Faixa de renda
Clientes com renda **abaixo de 20 mil** apresentam mais de 80% de inadimplência — a taxa cai de forma consistente conforme a renda aumenta.

## 6. Cruzamento grau de risco + finalidade (CTE)
Mesmo dentro dos perfis de maior risco (graus D-G), **MEDICAL** e **DEBTCONSOLIDATION** continuam entre as finalidades mais inadimplentes, mostrando que a finalidade do crédito é um fator de risco relevante por si só.

## 7. Histórico de default anterior
Clientes com histórico de calote no bureau de crédito têm **quase o dobro** da taxa de inadimplência (38%) em comparação a clientes sem histórico (18%).

---

# Autor

**Alan Barion de Sá**
Analista de Dados Júnior | Business Intelligence | Dados Financeiros
📧 alanbarion@gmail.com
🔗 [LinkedIn](https://linkedin.com/in/alan-barion-de-sá-674a69284)
🐙 [GitHub](https://github.com/alanbarion)
