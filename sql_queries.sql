1	select u.user_id,u.full_name,e.event_id,e.title,e.city from users u 
inner join registrations r on u.user_id=r.user_id 
inner join events e on r.event_id=e.event_id
where e.city=u.city and e.status="upcoming"
order by e.start_date;


2	select e.event_id,e.name,avg(rating) as avg_rating from events e
inner join feedback f on e.event_id=f.event_id 
group by e.event_id having count(f.feedback_id)>=10
order by avg_rating;


3	select u.user_id,count(event_id) from users u left join registrations r on u.user_id=r.user_id 
and r.registration_date > now()-interval 90 day
group by u.user_id
having count(event_id)=0;



4	select e.event_id,count(session_id) as no_of_sessions from events e inner join sessions s on e.event_id=s.event_id
where time(s.start_time)>="10:00:00" and time(s.end_time)<="12:00:00"
group by e.event_id ;


5	select u.city from users u left join registrations r on u.user_id=r.user_id 
group by city
order by count(distinct r.user_id) desc
limit 5;


6	select e.event_id,count(resource_id) from 
events e left join resources r on e.event_id=r.event_id 
group by e.event_id;


7	select u.user_id,u.full_name,f.rating,f.comments,e.title from 
users u inner join feedback f on u.user_id=f.user_id
inner join events e on f.event_id=e.event_id
where f.rating<3;


8	select e.event_id,e.title,count(s.session_id) as no_of_sessions from 
events e left join sessions s on e.event_id=s.event_id
where e.status="upcoming"
group by e.event_id;

9	select u.user_id,u.full_name,
count(case when e.status="upcoming" then 1 end) as upcoming_events_count,
count(case when e.status="completed" then 1 end) as completed_events_count,
count(case when e.status="cancelled" then 1 end) as cancelled_events_count
from users u inner join events e on u.user_id=e.organizer_id 
group by u.user_id,u.full_name;


10	select e.event_id from 
events e left join feedback f on f.event_id=e.event_id
inner join registrations r on r.event_id=e.event_id
group by e.event_id having count(f.feedback_id)=0;


11	select registration_date,count(distinct user_id) as count_of_users 
from registrations 
where registration_date>=curdate()-interval 7 day
group by registration_date
order by registration_date;


12	select e.event_id,count(session_id) as no_of_sessions 
from events e inner join sessions s on e.event_id=s.event_id
group by e.event_id
having no_of_sessions=(select count(session_id)
as no_of_sessions from events e1 inner join sessions s1 
on e1.event_id=s1.event_id group by e1.event_id 
order by count(s1.session_id) desc limit 1);


13	select e.city,avg(rating) as avg_rating 
from feedback f inner join events e on e.event_id=f.event_id
group by e.city;



14	select e.event_id,e.title, count(user_id) as no_of_users 
from events e inner join registrations r on e.event_id=r.event_id
group by e.event_id order by no_of_users desc limit 3;



15	select s1.session_id,s1.event_id,s1.start_time,s1.end_time,
s2.session_id,s2.event_id,s2.start_time,s2.end_time 
from sessions s1 inner join sessions s2 on s1.event_id=s2.event_id
where s1.start_time<s2.end_time and s1.end_time>s2.start_time and s1.session_id<s2.session_id;


16	select u.user_id from 
users u left join registrations r on u.user_id=r.user_id 
where u.registration_date>curdate() - interval 30 day
group by u.user_id having count(r.event_id)=0;



17	select s.speaker_name from sessions s 
group by s.speaker_name having count(session_id)>1;



18	select e.event_id,e.title from 
events e left join resources r on e.event_id=r.event_id
group by e.event_id,e.title
having count(resource_id)=0;



19	select e.event_id,count(distinct r.registration_id) as no_of_reg , 
avg(f.rating) from events e
left join registrations r on e.event_id=r.event_id
left join feedback f on e.event_id=f.event_id
where e.status="completed"
group by e.event_id;




20	select u.user_id,count(distinct r.event_id),count(distinct feedback_id) 
from users u left join registrations r 
on u.user_id=r.user_id left join feedback f on u.user_id=f.user_id
group by u.user_id;


21	select u.user_id,count(feedback_id) 
from users u left join feedback f on u.user_id=f.user_id
group by u.user_id
order by count(feedback_id) desc limit 5;


22	select u.user_id from users u inner join registrations r on u.user_id=r.user_id 
group by user_id
having count(r.event_id)!=count(distinct r.event_id);



23	select year(registration_date) as year, month(registration_date) 
as month,count(registration_id) from registrations 
where registration_date>curdate() - interval 12 month
group by year(registration_date),month(registration_date)
order by year(registration_date),month(registration_date);


24	select event_id,avg(timestampdiff(minute,start_time,end_time)) 
from sessions group by event_id;


25	select e.event_id from events e left join sessions s on 
e.event_id=s.event_id group by e.event_id 
having count(session_id)=0;