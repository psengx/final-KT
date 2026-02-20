-- Клиенты и их тренера с указанием филиала и зоны, в которых они занимаются 
select concat(cl.first_name, ' ', cl.last_name) as "Клиент", 
       concat(co.first_name, ' ', co.last_name) as "Тренер",
       r."name" as "Зона",
       b.address as "Филиал"
from clients cl
join coaches co on cl.coach_id = co.id
join rooms r on co.room_id = r.id
join branches b on b.id = co.branch_id

-- Статистика посещаемости филиалов
select b.address, count(*) from branches b
join attendances a on b.id = a.branch_id
group by b.address 
order by count(*) desc

-- Популярность залов
select r."name", count(*) from personal_workouts pw
join rooms r on pw.room_id = r.id
join clients c on pw.client_id = c.id
group by r."name" 
order by count(*) desc

-- Количество отмененных тренировок у клиентов
select concat(cl.first_name, ' ', cl.last_name) as "Клиент", count(*) as "Отменено тренировок" from clients cl
join personal_workouts pw on cl.id = pw.client_id
join statuses s on pw.status = s.id
where s."name" = 'Отменена'
group by cl.id 

-- Топ-посетителей
select concat(cl.first_name, ' ', cl.last_name) as "Клиент", count(*) as "Посещений" from attendances a 
join clients cl on a.client_id = cl.id
group by cl.id
order by count(*) desc
limit 5 

-- Клиенты, посещающие 2 и более вида тренировок
select * from 
(select concat(cl.first_name, ' ', cl.last_name) as "Клиент", 
count(*) as "Виды" from personal_workouts pw 
join clients cl on cl.id = pw.client_id
join rooms r on pw.room_id = r.id
group by cl.id) as "sub"
where "sub"."Виды" > 1