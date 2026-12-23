import pandas as pd 

data="data/"
clean="clean/"

orders=pd.read_csv(data+"olist_orders_dataset.csv")
items=pd.read_csv(data+"olist_order_items_dataset.csv")
customers=pd.read_csv(data+"olist_customers_dataset.csv")
products=pd.read_csv(data+"olist_products_dataset.csv")
translation=pd.read_csv(data+"product_category_name_translation.csv")

#Converting date columns

date_cols = ["order_purchase_timestamp","order_delivered_customer_date","order_estimated_delivery_date"]
for col in date_cols:
    orders[col]=pd.to_datetime(orders[col],errors="coerce")


#Keep delivered orders only and remove duplicates
orders=orders.dropna(subset=["order_delivered_customer_date"])
orders=orders.drop_duplicates(subset=["order_id"])

#New columns
orders["delivery_days"]=(orders["order_delivered_customer_date"]-orders["order_purchase_timestamp"]).dt.days
orders["is_late"]=(orders["order_delivered_customer_date"]>orders["order_estimated_delivery_date"]).astype(int)

#English category names
products=products.merge(translation,on="product_category_name",how="left")
products["category"]=products["product_category_name_english"].fillna(products["product_category_name"]).fillna("unknown")

#Add category to order items
items=items.merge(products[["product_id","category"]],on="product_id",how="left")


orders.to_csv(clean+"orders_clean.csv",index=False)
items.to_csv(clean+"order_items_clean.csv",index=False)
customers.to_csv(clean+"customers_clean.csv",index=False)
products.to_csv(clean+"products_clean.csv",index=False)

print("Delivered orders:",len(orders))
print("Late deliveries(%):",round(orders["is_late"].mean()*100,1))