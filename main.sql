use isp5_mikh_PR;

#1
select `name` as "Имя", `born` as "Дата рождения", `n_gradebook` as "Номер зачётной книжки", `d_adm` as "Дата поступления" from `students` order by `name` ASC;

#2
select count(*) as "Кол-во должников" from `debtors`;

#3
select `name` as "ФИО", `born` as "Год рождения" from `teachers` order by `born` DESC;

#4
select full_name as "Полное наименование предмета" from subjects  where full_name like '%тех%';

#5
select count(*) as "Кол-во Святых" from `students` where `name` like ('% _. С.');

#6
select name as "Студенты с Ф зак. на в" from students where name like ('%в _. _.');

#7
select name as "ФИО", YEAR(NOW()) - YEAR(born) as "Возраст" from teachers order by born ASC;

#8
select name as "Кому за сорок" from teachers where (YEAR(NOW()) - YEAR(born) >= 40) order by born DESC;

#9
select name as "Сентябрь горит ..." from students where (MONTH(born) = 9) order by name ASC;

#10
select (YEAR(born)) as "Год", COUNT(*) as "Количество" from students group by YEAR(born) order by COUNT(*) DESC;

#11
select name as "Лихие 90-е" from students where (YEAR(born) >= 1990 and YEAR(born) < 2000);

#12
select MIN(YEAR(NOW()) - YEAR(born)) as "Минимальный возраст", AVG(YEAR(NOW()) - YEAR(born)) as "Средний возраст", MAX(YEAR(NOW()) - YEAR(born)) as "Максимальный возраст" from students;

#13
select name as "ФИО", d_adm as "Дата поступления" from students where (YEAR(d_adm) = 2015);

#14
select COUNT(*) as "Кол-во лекц. зан. дек. 2020" from classes where (d_class like ('2020-12-%') and `c_type` = 'л');

#15
select COUNT(*) as "Кол-во практ. зан. сент. 2020" from classes where (d_class like ('2020-09-%') and c_type = 'п');

#16
select id as "Номер занятия", d_class as "Дата проведения" from classes where d_class like ('%-09-29');

#17
select full_name as "Полное наименование" from subjects where full_name like '%разработки%';

#18
select student as "Исключить" from debtors where (l_date < '2020-04-15');

#19
select c_type as "Тип занятия", COUNT(*) as "Количество" from classes group by c_type having COUNT(*) > 7;

#20
select n_gradebook as "№ зач. книжки", name as "ФИО" from students where n_gradebook between 1015 and 1035 and (name like ('_у%') or name like ('_о%'));

#21
select name as "Кафедра", manager as "Заведующий" from chairs where (manager like ('%а%'));

#22
select class as "Код занятия", ROUND(AVG(score), 2) as "Ср. оценка" from scores group by class;

#23
select dayname(d_class) as "День недели" from classes group by dayname(d_class) having count(*) > 3;