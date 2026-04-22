select sum (total_spent)
from (
select student_id, sum (amount)as total_spent
from payments
group by student_id
having sum (amount)>10000000
) as training;
/*
bảng dẫn xuất là bảng để ta dẫn yêu cầu tìm kiếm thông tin trong bảng
chuẩn SQL lại bắt buộc phải thực hiện yêu cầu gắt gao này ở mệnh đề FROM vì để cần tên cụ thể đẻ 
có thể dẫn xuất dữ liệu từ các lệnh select.
*/