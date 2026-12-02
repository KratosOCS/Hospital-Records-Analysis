show search_path;
set search_path to hospital;

-- I want to know all the visit ID and the doctor names
select visit_id, doctor_name from visits v 
full outer join doctors d 
on v.doctor_id = d.doctor_id 
order by visit_id
limit 40;