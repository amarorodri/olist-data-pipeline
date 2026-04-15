# Bronze Layer - Data Ingestion

## 📦 Fonte de dados

Dataset: Brazilian E-commerce Public Dataset (Olist)

## 📥 Método de ingestão

Os dados foram carregados manualmente via upload de arquivos CSV no BigQuery.

## 🗂️ Tabelas criadas

- bronze.customers_raw
- bronze.orders_raw
- bronze.items_raw
- bronze.payments_raw
- bronze.reviews_raw
- bronze.products_raw
- bronze.sellers_raw
- bronze.geolocation_raw

## ⚙️ Observações

- Nenhuma transformação foi aplicada nesta camada
- Dados mantidos no formato original (raw)
- Problema identificado no arquivo de reviews foi corrigido previamente via script Python (* abaixo)

## 🐍 Script utilizado


import pandas as pd
import csv

# caminho correto
file_path = "/Users/amarorodrigues/Desktop/olist_order_reviews_dataset.csv"

# leitura
df = pd.read_csv(
    file_path,
    engine="python",
    encoding="latin1"
)

# limpeza
df["review_comment_message"] = df["review_comment_message"].astype(str)
df["review_comment_message"] = df["review_comment_message"].str.replace("\n", " ")
df["review_comment_message"] = df["review_comment_message"].str.replace("\r", " ")
df["review_comment_message"] = df["review_comment_message"].str.replace('"', '')

# salvar corrigido
output_path = "/Users/amarorodrigues/Desktop/reviews_corrigido.csv"

df.to_csv(
    output_path,
    index=False,
    quoting=csv.QUOTE_ALL
)

print("✅ Arquivo corrigido criado no Desktop!")