create table customers(
customer_id int primary key,
customer_name varchar(50),
city varchar(50)
);
create table orders(
order_id int primary key,
customer_id int ,
order_date date,
total_price decimal(10,2),
foreign key (customer_id) references customers(customer_id)
);
create table order_item (
item_id int primary key,
order_id int ,
product_id int,
quantity int,
price decimal(10,2),
foreign key (order_id) references orders(order_id)
);
INSERT INTO customers (customer_id, customer_name, city) VALUES
(1, 'Nguyễn Văn A', 'Hà Nội'),
(2, 'Trần Thị B', 'Đà Nẵng'),
(3, 'Lê Văn C', 'Hồ Chí Minh'),
(4, 'Phạm Thị D', 'Hà Nội');

INSERT INTO orders (order_id, customer_id, order_date, total_price) VALUES
(101, 1, '2024-12-20', 3000),
(102, 2, '2025-01-05', 1500),
(103, 1, '2025-02-10', 2500),
(104, 3, '2025-02-15', 4000),
(105, 4, '2025-03-01', 800);

INSERT INTO order_item (item_id, order_id, product_id, quantity, price) VALUES
(1, 101, 1, 2, 1500),
(2, 102, 2, 1, 1500),
(3, 103, 3, 5, 500),
(4, 104, 2, 4, 1000);

select
	c.customer_id,
	c.customer_name,
	sum(o.total_price) as total_revenue,
	count(o.order_id) as order_count
from customers c
join orders o on c.customer_id = o.customer_id
group by c.customer_id, c.customer_name
having sum(o.total_price) > 2000;

SELECT 
    c.customer_id,
    c.customer_name,
    SUM(o.total_price) AS total_revenue
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING SUM(o.total_price) > (
    SELECT AVG(total_revenue)
    FROM (
        SELECT customer_id, SUM(total_price) AS total_revenue
        FROM orders
        GROUP BY customer_id
    ) t
);

SELECT 
    c.city,
    SUM(o.total_price) AS total_revenue
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.city
HAVING SUM(o.total_price) = (
    SELECT MAX(city_revenue)
    FROM (
        SELECT SUM(o2.total_price) AS city_revenue
        FROM customers c2
        JOIN orders o2 ON c2.customer_id = o2.customer_id
        GROUP BY c2.city
    ) t
);













	






