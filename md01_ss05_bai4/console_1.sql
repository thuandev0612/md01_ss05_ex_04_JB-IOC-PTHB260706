create database baitap_ss05_bai4;

create table shop.customers (
                                customer_id serial primary key,
                                customer_name varchar(100) not null,
                                city varchar(50) not null
);

create table shop.orders (
                             order_id serial primary key,
                             customer_id int not null,
                             order_date date not null,
                             total_amount numeric(15,2) not null
                                 check (total_amount >= 0),

                             foreign key (customer_id)
                                 references shop.customers(customer_id)
);

create table shop.order_items (
                                  item_id serial primary key,
                                  order_id int not null,
                                  product_name varchar(100) not null,
                                  quantity int not null
                                      check (quantity > 0),
                                  price numeric(15,2) not null
                                      check (price > 0),

                                  foreign key (order_id)
                                      references shop.orders(order_id)
);


insert into shop.customers (customer_name, city)
values
    ('Nguyễn Văn A', 'Hà Nội'),
    ('Trần Thị B', 'Đà Nẵng'),
    ('Lê Văn C', 'Hồ Chí Minh'),
    ('Phạm Thị D', 'Hà Nội'),
    ('Hoàng Văn E', 'Huế');


insert into shop.orders
(customer_id, order_date, total_amount)
values
    (1, '2026-07-01', 6000),
    (1, '2026-07-05', 7000),
    (2, '2026-07-08', 12000),
    (3, '2026-07-10', 4000),
    (4, '2026-07-12', 3000);


insert into shop.order_items
(order_id, product_name, quantity, price)
values
    (1, 'Chuột Logitech', 2, 2000),
    (1, 'Bàn phím cơ', 1, 2000),

    (2, 'Tai nghe Sony', 1, 7000),

    (3, 'Điện thoại Samsung', 3, 4000),

    (4, 'Ổ cứng SSD', 2, 2000),

    (5, 'Webcam Logitech', 1, 3000);


select
    c.customer_name as customer_name,
    o.order_date as order_date,
    o.total_amount as total_amount
from shop.customers c
         inner join shop.orders o
                    on c.customer_id = o.customer_id
order by o.order_date;

select
    sum(total_amount) as total_revenue,
    avg(total_amount) as average_order_value,
    max(total_amount) as largest_order,
    min(total_amount) as smallest_order,
    count(order_id) as order_count
from shop.orders;

select
    c.city,
    sum(o.total_amount) as total_revenue
from shop.customers c
         inner join shop.orders o
                    on c.customer_id = o.customer_id
group by c.city
having sum(o.total_amount) > 10000
order by total_revenue desc;

select
    c.customer_name,
    o.order_date,
    oi.product_name,
    oi.quantity,
    oi.price,
    oi.quantity * oi.price as item_total
from shop.customers c
         inner join shop.orders o
                    on c.customer_id = o.customer_id
         inner join shop.order_items oi
                    on o.order_id = oi.order_id
order by o.order_date, c.customer_name;

select
    c.customer_name,
    sum(o.total_amount) as total_revenue
from shop.customers c
         inner join shop.orders o
                    on c.customer_id = o.customer_id
group by c.customer_id, c.customer_name
having sum(o.total_amount) = (
    select max(customer_revenue)
    from (
             select
                 customer_id,
                 sum(total_amount) as customer_revenue
             from shop.orders
             group by customer_id
         ) as revenue_table
);

select customer_name
from shop.customers
where city = 'Hà Nội'

union

select c.customer_name
from shop.customers c
         inner join shop.orders o
                    on c.customer_id = o.customer_id
where o.total_amount >= 10000;

select customer_id, customer_name
from shop.customers
where city = 'Hà Nội'

intersect

select c.customer_id, c.customer_name
from shop.customers c
         inner join shop.orders o
                    on c.customer_id = o.customer_id;