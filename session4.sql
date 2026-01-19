create table customers(
customer_id serial primary key,
full_name varchar(50),
email varchar(100) not null unique,
phone varchar(15),
city varchar(20),
join_date date
);

create table products(
product_id serial primary key,
product_name varchar(100),
category varchar(30),
price numeric(15,2) check (price>=0),
stock_quantity int check(stock_quantity>=0)
);

create type status_enum as enum ('pending','confirmed','deliveried','sucess');

create table orders(
order_id serial primary key,
customer_id serial references customers(customer_id),
order_date date default current_date,
total_amount numeric(15,2) check (total_amount>=0),
status status_enum default 'pending'
);

insert into customers(full_name,email,phone,city,join_date) values
('Lê Mạnh Cường','cuong@gmail.com','0911066136','Hà Nội','2026-01-05'),
('Nguyễn Văn An','an.nguyen@gmail.com','0912345678','Hà Nội','2026-01-01'),
('Trần Thị Mai','mai.tran@gmail.com','0912345679','Hải Phòng','2026-01-02'),
('Lê Hoàng Nam','nam.le@gmail.com','0912345680','Đà Nẵng','2026-01-03'),
('Phạm Thu Trang','trang.pham@gmail.com','0912345681','Hồ Chí Minh','2026-01-04'),
('Vũ Minh Tuấn','tuan.vu@gmail.com','0912345682','Cần Thơ','2026-01-05'),
('Đỗ Thị Hương','huong.do@gmail.com','0912345683','Nam Định','2026-01-06'),
('Hoàng Đức Long','long.hoang@gmail.com','0912345684','Thanh Hóa','2026-01-07'),
('Bùi Ngọc Anh','anh.bui@gmail.com','0912345685','Nghệ An','2026-01-08'),
('Phan Quốc Việt','viet.phan@gmail.com','0912345686','Quảng Ninh','2026-01-09'),
('Đặng Thị Lan','lan.dang@gmail.com','0912345687','Bắc Ninh','2026-01-10');

select * from customers;

--insert sản phẩm--
--Thêm 15 sản phẩm thuộc 3 danh mục khác nhau--
insert into products(product_name,category,price,stock_quantity) values
('Máy tính dell core i7','Điện tử','18000000','11'),
('Laptop hp pavilion i5','Điện tử','15000000','9'),
('Macbook air m1','Điện tử','21000000','7'),
('Chuột logitech g102','Điện tử','350000','25'),
('Bàn phím cơ akko','Điện tử','1200000','18'),

('Máy giặt lg inverter','Gia dụng','8500000','6'),
('Tủ lạnh samsung 2 cánh','Gia dụng','12000000','5'),
('Nồi chiên không dầu philips','Gia dụng','3200000','14'),
('Máy hút bụi panasonic','Gia dụng','2800000','10'),
('Bếp điện từ kangaroo','Gia dụng','2600000','8'),

('Bàn làm việc gỗ','Văn phòng','1800000','12'),
('Ghế xoay văn phòng','Văn phòng','1500000','15'),
('Tủ hồ sơ sắt','Văn phòng','2200000','7'),
('Máy in hp laser','Văn phòng','4200000','6'),
('Máy hủy giấy văn phòng','Văn phòng','1900000','9');

insert into orders(customer_id,status) values
(1,'pending'),
(1,'confirmed'),
(1,'deliveried'),
(2,'sucess'),
(2,'pending'),
(2,'confirmed'),
(2,'deliveried'),
(3,'sucess'),
(3,'pending'),
(4,'confirmed'),
(4,'deliveried');

-- tạo thêm bảng order_detail--
create table order_detail(
order_id serial not null references orders(order_id),
product_id serial not null references orders(order_id),
quantity numeric (15,2),
price numeric (15,2),
primary key(order_id,product_id)
);

select * from customers;

--cập nhật trạng thái đơn hàng từ 'pending' sang 'confirmed'
update orders set status = 'confirm' where status ='pending';
select * from orders;

--xóa các sp có sl tồn kho = 0--
delete from products where stock_quantity = 0;
--xóa khách hàng không có đơn hàng nào--
delete from customer where customer_id not in (select distinct customer_id from orders );
--Tìm khách hàng theo tên (sử dụng ILIKE)--
select * from products where price between 10000000 and 15000000;
--Tìm khách hàng chưa có sdt (is null)
select * from customer where phone is null;
--Top 5 sản phẩm có giá cao nhất (ORDER BY + LIMIT)
select * from products order by price desc limit 5 offset 0;

--Phân trang danh sách đơn hàng (LIMIT + OFFSET)--
select * from orders limit 4 offset 4;

--Đếm số khách hàng theo thành phố (DISTINCT + COUNT)--

--Tìm đơn hàng trong khoảng thời gian (BETWEEN với DATE)--
select * from orders where order_date between '2026-01-10' and '2026-01-12';

--Sản phẩm chưa được bán (NOT EXISTS)--
select * from products where product_id not in (select distinct product_id from order_detail);





