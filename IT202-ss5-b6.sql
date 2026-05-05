-- 3
-- and có độ ưu tiên cao hơn or
-- nếu không dùng ngoặc để bọc thì or sẽ phá ràng buộc trước đó
-- vì vậy cần dùng ngoặc để nhóm điều kiện 

-- Bản vẽ Logic
-- cần dùng dấu ngoặc ()

-- Quy trình chống bẫy đầu vào
-- page là số trang
-- offset = (page - 1) * limit
-- luồng
-- input: page, limit
-- if page <=  0
-- set page = 1(làm giá trị mặc định an toàn)
-- if limit <= 0
-- set limit = 20
-- rồi offset = (page - 1) * limit

-- db
select *,
case
	when total_amount > 4000000 then 'Nguy hiểm'
	else 'Bình thường'
end as Alert_Level
from orders
where total_amount between 2000000 and 5000000
and status <> 'CANCELLED'
and (note like '%gấp%' or user_id is null)
order by total_amount desc
limit 20 offset 40;