"""Creates synthetic (made-up) e-commerce data."""
import csv, random
from datetime import date, timedelta

random.seed(42)
products = [(1,'Laptop','Electronics',55000,46000),(2,'Headphones','Electronics',2000,1200),
            (3,'Office Chair','Furniture',7000,5200),(4,'Desk','Furniture',9000,7000),
            (5,'Notebook Pack','Stationery',300,180),(6,'Backpack','Accessories',1500,900)]
regions = ['North','South','East','West']

def save(name, header, rows):
    with open(f'data/{name}.csv','w',newline='') as f:
        w = csv.writer(f); w.writerow(header); w.writerows(rows)

save('products', ['product_id','product_name','category','price','cost'], products)
save('customers', ['customer_id','region'], [(i, random.choice(regions)) for i in range(1,201)])
save('orders', ['order_id','order_date','customer_id','product_id','quantity'],
     [(i, date(2025,1,1)+timedelta(random.randrange(365)), random.randint(1,200),
       random.choices(range(1,7), [1,4,2,2,6,4])[0], random.randint(1,4)) for i in range(1,3001)])
