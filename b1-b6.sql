-- bài tập tổng hợp sql (từ bài 1 đến bài 6)

-- =============================================
-- 1. khởi tạo cấu trúc bảng 
-- =============================================

-- tạo bảng sản phẩm 
create table products (
    product_id int primary key,
    product_name varchar(255),
    price decimal(10,2),
    stock int,
    status enum('active', 'inactive'),
    sold_quantity int default 0
);

-- tạo bảng khách hàng (bài 2)
create table customers (
    customer_id int primary key,
    full_name varchar(255),
    email varchar(255),
    city varchar(255),
    status enum('active', 'inactive')
);

-- tạo bảng đơn hàng (bài 3 và bài 5)
create table orders (
    order_id int primary key,
    customer_id int,
    total_amount decimal(10,2),
    order_date date,
    status enum('pending', 'completed', 'cancelled'),
    foreign key (customer_id) references customers(customer_id)
);


-- 2. chèn dữ liệu mẫu (để có kết quả khi chạy select)


insert into products (product_id, product_name, price, stock, status, sold_quantity) values
(1, 'iphone 15', 25000000, 50, 'active', 100),
(2, 'samsung s23', 18000000, 30, 'active', 80),
(3, 'ốp lưng silicon', 150000, 200, 'active', 500),
(4, 'macbook air', 22000000, 15, 'inactive', 10),
(5, 'chuột không dây', 500000, 100, 'active', 150),
(6, 'tai nghe sony', 3500000, 20, 'active', 45);

insert into customers (customer_id, full_name, email, city, status) values
(1, 'nguyễn văn a', 'a@gmail.com', 'tp.hcm', 'active'),
(2, 'trần thị b', 'b@gmail.com', 'hà nội', 'active'),
(3, 'lê văn c', 'c@gmail.com', 'hà nội', 'inactive'),
(4, 'phạm văn d', 'd@gmail.com', 'tp.hcm', 'active');

insert into orders (order_id, customer_id, total_amount, order_date, status) values
(1, 1, 5500000, '2023-10-01', 'completed'),
(2, 2, 1200000, '2023-10-02', 'completed'),
(3, 1, 3000000, '2023-10-05', 'pending'),
(4, 3, 7000000, '2023-10-10', 'cancelled');


-- 3. giải bài tập

-- bài 1: danh sách sản phẩm
select * from products;
select * from products where status = 'active';
select * from products where price > 1000000;
select * from products where status = 'active' order by price asc;

-- bài 2: quản lý khách hàng
select * from customers;
select * from customers where city = 'tp.hcm';
select * from customers where status = 'active' and city = 'hà nội';
select * from customers order by full_name asc;

-- bài 3: đơn hàng của cửa hàng
select * from orders where status = 'completed';
select * from orders where total_amount > 5000000;
select * from orders order by order_date desc limit 5;
select * from orders where status = 'completed' order by total_amount desc;

-- bài 4: sản phẩm bán chạy
select * from products order by sold_quantity desc limit 10;
select * from products order by sold_quantity desc limit 5 offset 10;
select * from products where price < 2000000 order by sold_quantity desc;

-- bài 5: phân trang đơn hàng
-- trang 1
select * from orders where status != 'cancelled' order by order_date desc limit 5 offset 0;
-- trang 2
select * from orders where status != 'cancelled' order by order_date desc limit 5 offset 5;
-- trang 3
select * from orders where status != 'cancelled' order by order_date desc limit 5 offset 10;

-- bài 6: tìm kiếm và sắp xếp nâng cao
-- trang 1
select * from products 
where status = 'active' and price between 1000000 and 3000000
order by price asc 
limit 10 offset 0;

-- trang 2
select * from products 
where status = 'active' and price between 1000000 and 3000000
order by price asc 
limit 10 offset 10;