create database BTVN_SS5;
use BTVN_SS5;

create table categories (
	category_id int auto_increment,
    category_name varchar(100) not null unique,
    category_description varchar(1000),
    category_status bool default false,
    primary key (category_id)
);

create table products (
	product_id char(5),
    product_name varchar(150) not null unique,
    product_price decimal(10,2) check(product_price >=0) not null,
    product_title varchar(255) not null,
    product_status enum('còn hàng','hết hàng','đặt trước'),
    category_id int not null,
    primary key (product_id),
    foreign key (category_id) references categories(category_id)
);

INSERT INTO categories (category_name, category_description, category_status) VALUES
('Điện thoại', 'Các dòng điện thoại thông minh mới nhất', true),
('Laptop', 'Máy tính xách tay phục vụ công việc và giải trí', true),
('Phụ kiện', 'Các thiết bị hỗ trợ như tai nghe, cáp sạc', true),
('Đồ gia dụng', 'Thiết bị nhà bếp và làm sạch thông minh', false);

INSERT INTO products (product_id, product_name, product_price, product_title, product_status, category_id) VALUES
('P0001', 'iPhone 15 Pro', 25990000.00, 'Điện thoại cao cấp từ Apple', 'còn hàng', 1),
('P0002', 'Samsung Galaxy S24', 18990000.00, 'Flagship mới nhất của Samsung', 'còn hàng', 1),
('P0003', 'MacBook Air M2', 24000000.00, 'Laptop mỏng nhẹ, hiệu năng cao', 'còn hàng', 2),
('P0004', 'Dell XPS 13', 32000000.00, 'Laptop doanh nhân sang trọng', 'đặt trước', 2),
('P0005', 'Tai nghe AirPods Pro 2', 5500000.00, 'Tai nghe chống ồn chủ động', 'còn hàng', 3),
('P0006', 'Cáp sạc USB-C', 300000.00, 'Cáp sạc nhanh 20W', 'còn hàng', 3),
('P0007', 'Chuột Logitech MX Master 3S', 2800000.00, 'Chuột không dây công thái học', 'hết hàng', 3),
('P0008', 'Robot hút bụi Dreame', 8500000.00, 'Robot hút bụi lau nhà thông minh', 'còn hàng', 4),
('P0009', 'Nồi chiên không dầu Philips', 3200000.00, 'Nồi chiên dung tích lớn', 'còn hàng', 4),
('P0010', 'Máy lọc không khí Xiaomi', 2500000.00, 'Máy lọc không khí cho phòng ngủ', 'hết hàng', 4);

-- Tạo 2 bảng categories và products theo thiết kế
-- Yếu cầu: Tính tổng tiền các sản phẩm có trạng thái đang còn hàng theo nhóm danh mục
-- Chỉ lấy ra những danh mục có tổng tiền sản phẩm lớn hơn 1000000
-- Sắp xếp theo thứ tự từ lớn đến bé, lấy 2 bản ghi đầu tiên

select 	sum(product_price) as 'Tổng tiền', 
        c.category_name as 'Danh mục'
from products p
where p.product_status = 'còn hàng'
group by c.categories.category_id
having sum(p.product_price) > 1000000
order by sum(p.product_price) DESC
limit 2 offset 0;

CREATE TABLE Orders (
    order_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT NULL COMMENT 'Khóa ngoại liên kết bảng Users. Cho phép NULL đối với đơn ảo do hệ thống tự sinh.',
    total_amount DECIMAL(15, 2) NOT NULL COMMENT 'Tổng giá trị thanh toán của đơn hàng.',
    status VARCHAR(50) NOT NULL DEFAULT 'PENDING' COMMENT 'Trạng thái: PENDING, SUCCESS, CANCELLED, ...',
    note TEXT NULL COMMENT 'Ghi chú của khách hàng hoặc admin (VD: "giao gấp", "hàng dễ vỡ").',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT 'Thời gian tạo đơn',
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT 'Thời gian cập nhật cuối'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

select 
	order_id,
    user_id,
    total_amount,
    status,
    note,
    case 
		when total_amount > 4000000 then 'Nguy hiểm'
        else 'Bình thường'
	end as Alert_Level
from orders
where total_amount between 2000000 and 5000000
and status <> 'cancelled' 
and note like '%gấp%' or user_id is null
order by total_amount DESC
limit 30
offset 40; 