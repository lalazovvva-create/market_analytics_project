import random
import pandas as pd
import matplotlib.pyplot as plt
from faker import Faker
from sqlalchemy import create_engine

engine = create_engine(
    "postgresql+psycopg2://postgres:1234@localhost:5432/shop_analytics"
)

with engine.begin() as conn:
    conn.exec_driver_sql(
        "TRUNCATE TABLE orders RESTART IDENTITY;"
    )


fake = Faker("ru_RU")

statuses = [
    "аяқталды",
    "тасталған",
    "бас тартылды"
]

orders = []

for _ in range(1000):
    orders.append({
        "customer_id": random.randint(1, 1000),
        "order_date": fake.date_between(
            start_date="-2y",
            end_date="today"
        ),
        "status": random.choices(
            statuses,
            weights=[40, 50, 10],
            k=1
        )[0],
        "total_amount": random.randint(
            10000,
            900000
        )
    })

orders_df = pd.DataFrame(orders)

orders_df.to_sql(
    "orders",
    engine,
    if_exists="append",
    index=False
)

orders = pd.read_sql(
    "SELECT * FROM orders",
    engine
)

orders["order_date"] = pd.to_datetime(
    orders["order_date"]
)
orders.dropna(inplace=True)

monthly_sales = (
    orders
    .set_index("order_date")
    ["total_amount"]
    .resample("ME")
    .sum()
)


rolling_mean = monthly_sales.rolling(
    window=3
).mean()


pivot = pd.pivot_table(
    orders,
    index=orders["order_date"].dt.month,
    columns="status",
    values="total_amount",
    aggfunc="sum"
)
print("\nPivot Table:")
print(pivot)


sales_growth = (
    monthly_sales.pct_change() * 100
)
print("\nСатылым өзгерісі (%):")
print(sales_growth)


plt.figure(figsize=(10, 5))

plt.plot(
    monthly_sales.index,
    monthly_sales.values,
    label="Айлық сатылым"
)

plt.plot(
    rolling_mean.index,
    rolling_mean.values,
    label="3 айлық орташа"
)

plt.title("Айлық сатылым динамикасы")
plt.xlabel("Ай")
plt.ylabel("Сатылым көлемі")
plt.legend()

plt.show()


top_customers = (
    orders.groupby("customer_id")
    ["total_amount"]
    .sum()
    .sort_values(ascending=False)
    .head(5)
)

plt.figure(figsize=(8, 5))

plt.bar(
    top_customers.index.astype(str),
    top_customers.values
)

plt.title("LTV бойынша ТОП-5 клиент")
plt.xlabel("Клиент ID")
plt.ylabel("LTV")

plt.show()


orders["status"].value_counts().plot(
    kind="pie",
    autopct="%1.1f%%"
)

plt.title("Тапсырыс мәртебелерінің үлесі")
plt.ylabel("")

plt.show()


customer_stats = (
    orders.groupby("customer_id")
    .agg(
        orders_count=("customer_id", "count"),
        ltv=("total_amount", "sum")
    )
)

plt.figure(figsize=(8, 5))

plt.scatter(
    customer_stats["orders_count"],
    customer_stats["ltv"]
)

plt.title("Тапсырыс саны мен LTV байланысы")
plt.xlabel("Тапсырыс саны")
plt.ylabel("LTV")

plt.show()


plt.figure(figsize=(8, 5))

plt.hist(
    orders["total_amount"],
    bins=20
)

plt.title("Тапсырыс сомаларының таралуы")
plt.xlabel("Тапсырыс сомасы")
plt.ylabel("Жиілік")

plt.show()