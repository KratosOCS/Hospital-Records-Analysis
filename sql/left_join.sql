show search_path;
set search_path to hospital;

select * from visits v;

-- Show every doctor, and if they have any visits, include those visit details.
select
    d.doctor_name,
    v.visit_id,
    v.date_of_visit
from doctors d
left join visits v
    on d.doctor_id = v.doctor_id
order by d.doctor_name;

-- Count visits for every doctor
select
    d.doctor_name,
    count(v.visit_id) as total_visits
from doctors d
left join visits v
    on d.doctor_id = v.doctor_id
group by d.doctor_name
order by total_visits desc;