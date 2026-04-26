create database b2;
use b2;
drop database b2;

-- Lấy danh sách các sản phẩm thuộc danh mục 'Nước giải khát' có giá bán từ 10.000đ đến 50.000đ và vẫn còn hàng trong kho.
SELECT *
FROM products
WHERE category = 'Nước giải khát'
  AND price BETWEEN 10000 AND 50000
  AND numbers > 0;
  
-- Tìm những khách hàng có họ là "Nguyễn" HOẶC địa chỉ ở "Hà Nội".
select * 
from customer 
where name_firts  like '%Nguyễn%'
or address = 'Hà Nội';

-- In ra danh sách tổng quan Đơn hàng gồm: Mã Đơn, Ngày Mua, Trạng thái và Tên Khách Hàng. Sắp xếp kết quả theo ngày mua mới nhất lên đầu.
select id_order , date_order, status , name_cus
from orders
order by date_order desc;

-- Một khách hàng gọi lên tổng đài hỏi về chi tiết hóa đơn. Hãy in ra biên lai gồm: Tên khách hàng, Ngày mua, Tên sản phẩm, Số lượng mua, Đơn giá.
select  c.name,
       o.date_order,
       p.product_name,
       od.quantity,
       p.price
from orders o
join customer c on o.customer_id = c.customer_id
join order_details od on o.id_order = od.order_id
join products p on od.product_id = p.product_id;


-- Phòng Marketing cần danh sách những khách hàng chưa từng mua bất kỳ đơn hàng nào để gửi mã giảm giá kích cầu. Lấy ra thông tin của họ. 
select id_cus, name_cus
from customer
where id_cus not in (
	select  customer_id
    from orders
);