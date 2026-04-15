import pandas as pd
import csv
import os

def fix_reviews_csv(input_path, output_path):
    try:
        print("Lendo arquivo...")

        df = pd.read_csv(
            input_path,
            engine="python",
            encoding="latin1"
        )

        print("Limpando dados...")

        df["review_comment_message"] = df["review_comment_message"].astype(str)
        df["review_comment_message"] = df["review_comment_message"].str.replace("\n", " ", regex=False)
        df["review_comment_message"] = df["review_comment_message"].str.replace("\r", " ", regex=False)
        df["review_comment_message"] = df["review_comment_message"].str.replace('"', '', regex=False)

        print("Salvando arquivo corrigido...")

        df.to_csv(
            output_path,
            index=False,
            quoting=csv.QUOTE_ALL
        )

        print("Arquivo corrigido com sucesso!")

    except Exception as e:
        print(f"Erro ao processar arquivo: {e}")


if __name__ == "__main__":
    base_path = os.path.expanduser("~/Desktop")

    input_file = os.path.join(base_path, "olist_order_reviews_dataset.csv")
    output_file = os.path.join(base_path, "reviews_corrigido.csv")

    fix_reviews_csv(input_file, output_file)
