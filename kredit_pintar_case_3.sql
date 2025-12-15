# Create the database named 'kredit_pintar' and use the database for this case.
create database kredit_pintar;
use kredit_pintar;

# Prepare the empty table that already has required columns in it.
create table log_order(
	order_id varchar(255),
    status_order varchar(255),
    order_qty int,
    amount int,
    start_date datetime,
    end_date datetime
);

# Enter the values that are already described before.
insert into log_order
values ('ORD-12345', 'NEW_ORDER', 10, 100000, '2021-02-25 17:09:35', '2021-02-25 17:09:35'),
('ORD-12345', 'PICK_AND_PACK', 9, 90000, '2021-02-26 13:09:35', '2021-02-26 13:09:35'),
('ORD-12345', 'IN_TRANSIT', 9, 90000, '2021-02-27 17:09:35', '2021-02-27 17:09:35'),
('ORD-23456', 'NEW_ORDER', 9, 100000, '2021-02-19 18:09:35', '2021-02-19 18:09:35'),
('ORD-23456', 'PICK_AND_PACK', 9, 100000, '2021-02-25 13:09:35', '2021-02-25 13:09:35'),
('ORD-23456', 'IN_TRANSIT', 9, 100000, '2021-02-27 15:09:35', '2021-02-27 15:09:35'),
('ORD-23456', 'COMPLETED', 9, 100000, '2021-02-27 20:09:35', '2021-02-27 20:09:35');

# Generate the order summary
select 
order_id, 
timestampdiff(
	day, min(case when status_order='NEW_ORDER' then start_date end), max(case when status_order='PICK_AND_PACK' then start_date end)
    ) in_process_in_day,
timestampdiff(
	hour, min(case when status_order='NEW_ORDER' then start_date end), max(case when status_order='PICK_AND_PACK' then start_date end)
) in_process_in_hour,
min(case when status_order='NEW_ORDER' then order_qty end) new_order_quantity_order,
min(case when status_order='PICK_AND_PACK' then order_qty end) pick_and_pack_quantity_order,
case
	when min(case when status_order='NEW_ORDER' then order_qty end) = min(case when status_order='PICK_AND_PACK' then order_qty end) then 'fully fulfilled'
    else concat(
		min(case when status_order='NEW_ORDER' then order_qty end) - min(case when status_order='PICK_AND_PACK' then order_qty end), ' qty not fulfilled'
    )
end fulfill_status
from log_order group by 1;