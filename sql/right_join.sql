show search_path;
set search_path to hospital;

select * from visits v;

-- Show all visits and the doctor responsible
select doctor_name, visit_id, v.date_of_visit
from visits v 
right join doctors d 
on d.doctor_id = v.doctor_id
order by v.visit_id;


