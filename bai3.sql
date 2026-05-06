delimiter //
-- dữ liệu đầu vào là tổng chi phí (total) và diện bệnh nhân (patient_type), dữ liệu đầu ra là amount, 2 dữ liệu đầu vào là in còn dữ liệu đầu ra là out, riêng patient_type là varchar, còn lại là int
-- tạo procedure tính toán logic theo điều kiện if else dựa vào đề bài cho
-- triển khai: 
create procedure Amount(in total int, in patient_type varchar(10), out amount int)
begin
	if total <= 0 and patient_type is null then
		set amount = 0;
        select 'Lỗi: Chi phí không hợp lệ' as Message;
	elseif patient_type = 'BHYT' then
		set amount = total * 0.2;
        select 'Đã tính toán xong (BHYT)' as Message;
	elseif patient_type = 'VIP' then
		set amount= total * 0.9;
        select 'Đã tính toán xong (VIP)' as Message;
	else 
		set amount= total;
        select 'Đã tính toán xong (THUONG)' as Message;
	end if;
end // 

delimiter ;

-- kiểm thử
call Amount(-50, '', @amount);
select @amount;

call Amount(10, 'BHYT', @amount);
select @amount;

call Amount(10, 'VIP', @amount);
select @amount;

call Amount(10, 'THUONG', @amount);
select @amount;


	
		
	