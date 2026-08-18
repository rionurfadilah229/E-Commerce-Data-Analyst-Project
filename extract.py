import pandas as pd
from sqlalchemy import create_engine

DB_USER = "rio"
DB_PASSWORD = "rio123"
DB_HOST = "localhost"
DB_PORT = "5433"
DB_NAME = "ecommerce_da"

engine = create_engine(f"postgresql://{DB_USER}:{DB_PASSWORD}@{DB_HOST}:{DB_PORT}/{DB_NAME}")

df_customers = pd.read_sql("SELECT * FROM customers;", engine)
df_products = pd.read_sql("SELECT * FROM products;", engine)
df_orders = pd.read_sql("SELECT * FROM orders;", engine)
df_order_items = pd.read_sql("SELECT * FROM order_items;", engine)

print("customers:", df_customers.shape)
print("products:", df_products.shape)
print("orders:", df_orders.shape)
print("order_items:", df_order_items.shape)

print("\nContoh data customers:")
print(df_customers.head())

df_customers.to_csv("data/raw/customers_raw.csv", index=False)
df_products.to_csv("data/raw/products_raw.csv", index=False)
df_orders.to_csv("data/raw/orders_raw.csv", index=False)
df_order_items.to_csv("data/raw/order_items_raw.csv", index=False)

print("\nSelesai extract. File CSV mentah tersimpan di folder data/raw/")
