-- Code đầu
	select title, price
    from Courses
    where price = (select price from Courses where instructor_id = 5);

/*
	- Khi được thêm các khóa học với các giá khác nhau làm phần SELECT bên trong trả về nhiều hơn 1 giá trị
    khiến phần price bên ngoài không biết gán giá trị nào -> Báo Lỗi
    - Cách sửa: Thay '=' bằng IN 
*/
-- Sau khi sửa 
select title, price
from Courses
where price in (select price from Courses where instructor_id = 5);