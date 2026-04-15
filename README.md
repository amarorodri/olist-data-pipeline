# Olist Data Pipeline

Pipeline de dados end-to-end construído com arquitetura **Medallion (Bronze, Silver, Gold)** para transformar dados brutos de e-commerce em informações analíticas prontas para BI.

---

## Contexto do Projeto

Empresas de e-commerce lidam com dados distribuídos em múltiplas fontes (pedidos, pagamentos, clientes, produtos).
Sem tratamento adequado, esses dados não são confiáveis para análise.

Este projeto simula um cenário real onde é necessário:

* ingerir dados brutos
* tratar inconsistências
* garantir qualidade
* disponibilizar métricas confiáveis para tomada de decisão

---

## Objetivo

Construir um pipeline completo que:

* transforma dados transacionais em dados analíticos
* garante consistência e rastreabilidade
* evita problemas comuns como duplicidade e inconsistência
* entrega dados prontos para consumo no Power BI

---

## Arquitetura

```
CSV → Bronze → Silver → Gold → Power BI
        ↑
     Python + SQL
```

---

## ⚙️ Tecnologias utilizadas

* Google BigQuery
* SQL
* Python
* Git / GitHub

---

## 📦 Estrutura do Projeto

```
olist-data-pipeline/
│
├── sql/
│   ├── bronze/        # ingestão e documentação dos dados brutos
│   ├── silver/        # tratamento e padronização
│   ├── gold/          # modelagem analítica
│
├── python/
│   └── fix_reviews_csv.py  # tratamento de arquivo com inconsistência
│
├── docs/
│   └── architecture.png (em construção)
│
└── README.md
```

---

## Camada Bronze (Raw)

* Dados ingeridos via upload de arquivos CSV
* Nenhuma transformação aplicada
* Objetivo: garantir rastreabilidade dos dados originais

Exemplos:

* `orders_raw`
* `customers_raw`
* `payments_raw`

---

## Camada Silver (Tratamento)

Responsável por garantir qualidade dos dados:

* remoção de nulos críticos
* padronização de tipos (CAST, DATE)
* tratamento de inconsistências
* enriquecimento de dados (ex: tradução de categorias)

Exemplo de transformação:

```sql
SELECT
  order_id,
  DATE(order_purchase_timestamp) AS order_date
FROM bronze.orders_raw
WHERE order_id IS NOT NULL
```

---

## Camada Gold (Analítica)

Camada final com dados prontos para análise.

### Principais tabelas:

* `sales_order_level`
* `payments_agg`
* `reviews_agg`

### Destaques:

* controle de granularidade (nível item)
* agregação prévia de pagamentos para evitar duplicidade
* uso de SAFE_DIVIDE para evitar erro de divisão por zero

---

## Destaques técnicos

* Tratamento de CSV com erro de formatação (aspas quebradas) utilizando Python
* Uso de SAFE_DIVIDE no BigQuery para queries resilientes
* Controle de granularidade em joins para evitar duplicação de métricas
* Criação de tabelas agregadas (`payments_agg`, `reviews_agg`)
* Separação clara entre camadas Bronze, Silver e Gold

---

## Resultado

A camada Gold entrega dados prontos para consumo em ferramentas de BI, permitindo análises como:

* receita total
* ticket médio
* performance por categoria
* análise de reviews vs vendas
* análise geográfica de clientes e sellers

---

## Como reproduzir o projeto

1. Fazer upload dos arquivos CSV no BigQuery (camada Bronze)
2. Executar scripts SQL da camada Silver
3. Executar scripts SQL da camada Gold
4. Conectar ferramenta de BI (ex: Power BI)

---

## Possíveis evoluções

* implementação de ingestão automatizada (Airflow)
* carga incremental
* particionamento de tabelas no BigQuery
* testes de qualidade de dados
* modelagem dimensional (star schema)

---

## Autor Jose Amaro Rodrigues

Projeto desenvolvido para portfólio na área de Dados (Analytics / Data Engineering).
