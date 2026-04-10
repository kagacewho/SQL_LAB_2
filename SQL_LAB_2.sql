use WHOKIP

create table faculty (
id int identity(1,1) primary key,
faculty_name nvarchar(50)
)

create table form (
id int identity(1,1) primary key,
form_name nvarchar(50)
)

create table [hours] (
id int identity(1,1) primary key,
course nvarchar(50),
faculty_id int,
form_id int,
all_h int,
inclass_h int,
foreign key (faculty_id) references faculty(id),
foreign key (form_id) references form(id)
)

create table stud (
ID int identity(1,1) primary key,
last_name nvarchar(25),
f_name nvarchar(25),
s_name nvarchar(25),
br_date date,
in_date date,
exm date
)

create table teach (
id int identity(1,1) primary key,
last_name nvarchar(50),
f_name nvarchar(50),
s_name nvarchar(50),
br_date date,
start_work_date date
)

create table subj (
id int identity(1,1) primary key,
subj nvarchar(100),
[hours] int
)

create table process (
stud_id int,
hours_id int,
primary key (stud_id, hours_id),
foreign key (hours_id) references [hours](id),
foreign key (stud_id) references stud(id)
)

create table work (
teach_id int,
subj_id int,
hours_id int,
primary key (subj_id, hours_id, teach_id),
foreign key (teach_id) references teach(id),
foreign key (subj_id) references subj(id),
foreign key (hours_id) references [hours](id)
)

INSERT INTO faculty (faculty_name) VALUES
('ФПК'),('ФПМ')

INSERT INTO form (form_name) VALUES
('очная'),('заочная'),('вечерняя')

INSERT INTO hours (course, faculty_id, form_id, all_h, inclass_h) VALUES
('Курс 1', 1, 2, 300, 100),
('Курс 1', 1, 2, 300, 100),
('Курс 1', 1, 2, 300, 100),
('Курс 2', 1, 3, 500, 400),
('Курс 2', 1, 3, 450, 370),
('Курс 3', 2, 1, 500, 450),
('Курс 3', 2, 1, 500, 450),
('Курс 3', 2, 1, 450, 400),
('Курс 4', 2, 2, 350, 100),
('Курс 4', 2, 2, 360, 120),
('Курс 4', 2, 2, 370, 130)

INSERT INTO stud (last_name, f_name, s_name, br_date, in_date, exm) VALUES
('Стрынгель','К',NULL,'1983-12-12','2016-09-01',8),
('Козлова','Д','Е','1983-10-12','2015-09-01',8.4),
('Федоров','Н','Н','1981-12-07','2014-09-01',7),
('Рингель','П','О','1973-02-15','2016-09-01',8),
('Бежик','Н','Н','1993-12-11','2016-09-01',4.5),
('Осипчик','Н','Н','1983-12-16','2015-09-01',7.7),
('Белый','С','С','1987-06-27','2015-09-01',6.7),
('Ботяновский','А','С','1987-07-23','2015-09-01',7.6),
('Слободницкий','С','А','1987-08-03','2015-09-01',6.7),
('Рогатка','П','Р','1986-10-27','2016-09-01',7.4),
('Федоренко','П','Р','1995-04-26','2016-09-01',5.6),
('Зингель','П','В','1990-04-25','2015-09-01',3.4),
('Михеенок','Л','Н','1989-03-13','2015-09-01',5.3),
('Савицкая','Л','Н','1995-07-05','2014-09-01',7.7),
('Ковальчук','О','Е','1964-05-23','2016-09-01',7.6),
('Заболотная','Л','И','1986-09-14','2016-09-01',4.7),
('Ковриго','И',NULL,'1992-03-01','2015-09-01',7.7),
('Шарапо','М',NULL,'1997-03-25','2015-09-01',8.7),
('Сафроненко','Н','Л','1992-05-25','2014-09-01',7.7),
('Зайцева','Т','Я','1994-07-25','2014-09-01',5.6)

INSERT INTO subj (subj, [hours]) VALUES
('Дифференциальные исчисления', NULL),
('Геометрия и алгебра', NULL),
('Теория вероятности', NULL),
('Теория множеств', NULL),
('Методы численного анализа', NULL),
('Прикладная статистика', NULL),
('Философия', NULL),
('Социология', NULL),
('Методы машинного обучения', NULL),
('Методы выпуклой оптимизации', NULL),
('Основы алгоритмизации', NULL),
('Основы операционных систем', NULL),
('Объектно-ориенторованное программирование', NULL),
('Компонентное программирование', NULL),
('Средства визуального программирования', NULL),
('Современные языки программирования', NULL),
('Тестирование программного обеспечения', NULL)

INSERT INTO teach (last_name, f_name, s_name, br_date, start_work_date) VALUES
('Скворцов','К',NULL,'1983-12-12','2016-09-01'),
('Сидоренко','Л','К','1983-12-12','2016-09-01'),
('Круглов','К','Д','1986-08-25','2014-09-01'),
('Загорова','К','Д','1979-10-05','2010-09-01'),
('Зуров','П',NULL,'1978-07-12','2016-09-01'),
('Журков','К',NULL,'1986-11-16','2015-09-01'),
('Курт','П','Р','1978-07-12','2016-09-01'),
('Кипеня','Д','А','1984-01-09','2013-09-01'),
('Зорков','К','А','1989-12-12','2016-09-01'),
('Иридова','Т','К','1983-04-12','2016-09-01')

INSERT INTO process VALUES
(1,1),(2,2),(3,3),(4,3),(5,4),(6,4),(7,5),(8,5),(9,5),(10,6),(11,6),(12,7),(13,7),(14,8),(15,9),(16,9),(17,10),(18,10),(19,11),(20,11)

INSERT INTO work VALUES
(1,1,6),(1,2,6),(2,3,6),
(1,1,9),(2,2,9),(2,3,9),
(3,4,7),(3,5,7),(4,6,7),
(3,4,10),(3,5,10),(4,6,10),
(5,7,8),(5,8,8),(2,9,8),(6,10,8),
(7,7,11),(7,8,11),(2,9,11),(6,10,11),
(1,11,1),(1,12,1),(2,13,1),
(1,11,4),(1,12,4),(2,13,4),
(8,14,2),(9,15,2),(10,13,2),
(8,14,5),(9,15,5),(10,13,5),
(7,7,3),(7,8,3),(10,16,3),(10,17,3),
(7,7,5),(7,8,5),(10,16,5),(10,17,5)
-- SELECT
-- 1
SELECT f.faculty_name факультет, AVG(s.exm) ср_балл_заоч
FROM stud s
JOIN process p ON s.ID = p.stud_id
JOIN hours h ON p.hours_id = h.id
JOIN faculty f ON h.faculty_id = f.id
JOIN form fo ON h.form_id = fo.id
WHERE fo.form_name = 'заочная'
GROUP BY f.faculty_name
-- 2
SELECT f.faculty_name факультет, h.course курс, MAX(s.exm) макс_балл
FROM stud s
JOIN process p ON s.ID = p.stud_id
JOIN hours h ON p.hours_id = h.id
JOIN faculty f ON h.faculty_id = f.id
GROUP BY f.faculty_name, h.course
ORDER BY f.faculty_name, h.course
-- 3
SELECT f.faculty_name факультет, AVG(s.exm) ср_балл
FROM stud s
JOIN process p ON s.ID = p.stud_id
JOIN hours h ON p.hours_id = h.id
JOIN faculty f ON h.faculty_id = f.id
GROUP BY f.faculty_name
HAVING AVG(s.exm) > 7
-- 4
SELECT h.course курс, f.faculty_name факультет, fo.form_name форма, AVG(s.exm) ср_балл
FROM stud s
JOIN process p ON s.ID = p.stud_id
JOIN hours h ON p.hours_id = h.id
JOIN faculty f ON h.faculty_id = f.id
JOIN form fo ON h.form_id = fo.id
GROUP BY h.course, f.faculty_name, fo.form_name
HAVING AVG(s.exm) > 7.5
ORDER BY h.course, f.faculty_name
-- 5
SELECT f.faculty_name факультет, h.course курс, MIN(s.exm) мин_балл
FROM stud s
JOIN process p ON s.ID = p.stud_id
JOIN hours h ON p.hours_id = h.id
JOIN faculty f ON h.faculty_id = f.id
GROUP BY f.faculty_name, h.course
ORDER BY f.faculty_name, h.course
-- 6
SELECT f.faculty_name факультет, fo.form_name форма, MIN(s.exm) мин_балл
FROM stud s
JOIN process p ON s.ID = p.stud_id
JOIN hours h ON p.hours_id = h.id
JOIN faculty f ON h.faculty_id = f.id
JOIN form fo ON h.form_id = fo.id
GROUP BY f.faculty_name, fo.form_name
HAVING MIN(s.exm) > 6
-- 7
SELECT s.last_name + ' ' + s.f_name студент,
       h.course курс,
       h.all_h - h.inclass_h самост_часы
FROM stud s
JOIN process p ON s.ID = p.stud_id
JOIN hours h ON p.hours_id = h.id
JOIN faculty f ON h.faculty_id = f.id
JOIN form fo ON h.form_id = fo.id
WHERE f.faculty_name = 'ФПК'
  AND h.course = 'Курс 3'
  AND fo.form_name = 'заочная'
-- 8
SELECT f.faculty_name факультет, h.course курс, fo.form_name форма,
       h.all_h - h.inclass_h самост_часы
FROM stud s
JOIN process p ON s.ID = p.stud_id
JOIN hours h ON p.hours_id = h.id
JOIN faculty f ON h.faculty_id = f.id
JOIN form fo ON h.form_id = fo.id
WHERE h.all_h - h.inclass_h > 150
GROUP BY f.faculty_name, h.course, fo.form_name, h.all_h, h.inclass_h
ORDER BY самост_часы DESC
-- 9
SELECT t.last_name + ' ' + t.f_name преподаватель,
       COUNT(DISTINCT w.subj_id) предметов
FROM teach t
JOIN work w ON t.id = w.teach_id
GROUP BY t.last_name, t.f_name
ORDER BY предметов DESC
-- 10
SELECT f.faculty_name факультет,
       COUNT(DISTINCT w.teach_id) преподавателей
FROM faculty f
JOIN hours h ON f.id = h.faculty_id
JOIN work w ON h.id = w.hours_id
GROUP BY f.faculty_name
-- 11
SELECT subj.subj предмет, MAX(subj.[hours]) макс_часов
FROM subj
GROUP BY subj.subj
-- 12
SELECT t.last_name + ' ' + t.f_name преподаватель,
       COUNT(DISTINCT w.subj_id) предметов
FROM teach t
JOIN work w ON t.id = w.teach_id
GROUP BY t.last_name, t.f_name
HAVING COUNT(DISTINCT w.subj_id) > 1
ORDER BY предметов DESC
-- 13
SELECT f.faculty_name факультет, h.course курс,
       SUM(su.[hours]) сумма_часов
FROM hours h
JOIN faculty f ON h.faculty_id = f.id
JOIN work w ON h.id = w.hours_id
JOIN subj su ON w.subj_id = su.id
GROUP BY f.faculty_name, h.course
ORDER BY f.faculty_name, h.course
-- 14
SELECT f.faculty_name факультет, h.course курс,
       COUNT(DISTINCT w.subj_id) предметов
FROM hours h
JOIN faculty f ON h.faculty_id = f.id
JOIN work w ON h.id = w.hours_id
WHERE h.course = 'Курс 2'
GROUP BY f.faculty_name, h.course
ORDER BY f.faculty_name DESC, h.course
-- 15
SELECT f.faculty_name факультет,
       COUNT(DISTINCT w.subj_id) предметов_иностр
FROM faculty f
JOIN hours h ON f.id = h.faculty_id
JOIN work w ON h.id = w.hours_id
JOIN teach t ON w.teach_id = t.id
WHERE t.s_name IS NULL
GROUP BY f.faculty_name
ORDER BY предметов_иностр DESC
-- JOIN
-- 1
SELECT
    f.faculty_name AS факультет,
    h.course AS курс,
    s.last_name + ' ' + s.f_name + ISNULL(' ' + s.s_name, '') AS студент,
    DATEDIFF(YEAR, s.br_date, GETDATE()) AS возраст
FROM stud s
JOIN process p ON s.ID = p.stud_id
JOIN hours h ON p.hours_id = h.id
JOIN faculty f ON h.faculty_id = f.id
JOIN form fo ON h.form_id = fo.id
WHERE fo.form_name = 'заочная'
  AND DATEDIFF(YEAR, s.br_date, GETDATE()) < 37
-- 2
SELECT
    f.faculty_name AS факультет,
    COUNT(DISTINCT s.ID) AS количество_студентов
FROM stud s
JOIN process p ON s.ID = p.stud_id
JOIN hours h ON p.hours_id = h.id
JOIN faculty f ON h.faculty_id = f.id
GROUP BY f.faculty_name
-- 3
SELECT
    fo.form_name AS форма_обучения,
    COUNT(DISTINCT s.ID) AS количество_студентов
FROM stud s
JOIN process p ON s.ID = p.stud_id
JOIN hours h ON p.hours_id = h.id
JOIN form fo ON h.form_id = fo.id
GROUP BY fo.form_name
-- 4
SELECT
    f.faculty_name AS факультет,
    AVG(DATEDIFF(YEAR, s.br_date, CAST(CAST(YEAR(GETDATE()) AS VARCHAR(4)) + '-12-31' AS DATE))) AS средний_возраст
FROM stud s
JOIN process p ON s.ID = p.stud_id
JOIN hours h ON p.hours_id = h.id
JOIN faculty f ON h.faculty_id = f.id
GROUP BY f.faculty_name
-- 5
SELECT
    s.last_name + ' ' + s.f_name AS студент,
    s.in_date AS дата_поступления,
    f.faculty_name AS факультет,
    h.course AS курс,
    fo.form_name AS форма_обучения
FROM stud s
JOIN process p ON s.ID = p.stud_id
JOIN hours h ON p.hours_id = h.id
JOIN faculty f ON h.faculty_id = f.id
JOIN form fo ON h.form_id = fo.id
WHERE s.s_name IS NULL
-- 6
SELECT TOP 1 WITH TIES
    f.faculty_name AS факультет,
    COUNT(DISTINCT s.ID) AS количество_поступивших
FROM stud s
JOIN process p ON s.ID = p.stud_id
JOIN hours h ON p.hours_id = h.id
JOIN faculty f ON h.faculty_id = f.id
WHERE YEAR(s.in_date) = 2015
GROUP BY f.faculty_name
ORDER BY COUNT(DISTINCT s.ID) DESC
-- 7
SELECT
    f.faculty_name AS факультет,
    fo.form_name AS форма_обучения,
    COUNT(DISTINCT s.ID) AS количество_студентов
FROM stud s
JOIN process p ON s.ID = p.stud_id
JOIN hours h ON p.hours_id = h.id
JOIN faculty f ON h.faculty_id = f.id
JOIN form fo ON h.form_id = fo.id
WHERE YEAR(s.in_date) = 2014
GROUP BY f.faculty_name, fo.form_name
-- 8
SELECT DISTINCT
    f.faculty_name AS факультет
FROM hours h
JOIN faculty f ON h.faculty_id = f.id
JOIN form fo ON h.form_id = fo.id
WHERE fo.form_name = 'заочная'
-- 9
SELECT
    f.faculty_name AS факультет,
    fo.form_name AS форма_обучения,
    h.course AS курс
FROM faculty f
JOIN hours h ON f.id = h.faculty_id
JOIN form fo ON h.form_id = fo.id
GROUP BY f.faculty_name, fo.form_name, h.course
ORDER BY f.faculty_name, fo.form_name, h.course
-- 10
SELECT
    f.faculty_name AS факультет,
    fo.form_name AS форма_обучения,
    COUNT(DISTINCT s.ID) AS количество_студентов
FROM stud s
JOIN process p ON s.ID = p.stud_id
JOIN hours h ON p.hours_id = h.id
JOIN faculty f ON h.faculty_id = f.id
JOIN form fo ON h.form_id = fo.id
GROUP BY f.faculty_name, fo.form_name
-- 11
SELECT
    f.faculty_name AS факультет,
    fo.form_name AS форма_обучения,
    h.course AS курс,
    COUNT(DISTINCT s.ID) AS количество_студентов
FROM stud s
JOIN process p ON s.ID = p.stud_id
JOIN hours h ON p.hours_id = h.id
JOIN faculty f ON h.faculty_id = f.id
JOIN form fo ON h.form_id = fo.id
WHERE h.course IN ('Курс 1', 'Курс 3')
GROUP BY f.faculty_name, fo.form_name, h.course
ORDER BY f.faculty_name, h.course, fo.form_name
-- 12
SELECT
    f.faculty_name AS факультет,
    h.course AS курс,
    COUNT(DISTINCT s.ID) AS количество_иностранцев
FROM stud s
JOIN process p ON s.ID = p.stud_id
JOIN hours h ON p.hours_id = h.id
JOIN faculty f ON h.faculty_id = f.id
WHERE s.s_name IS NULL
GROUP BY f.faculty_name, h.course
-- 13
SELECT
    f.faculty_name AS факультет,
    h.course AS курс,
    COUNT(DISTINCT s.ID) AS количество_студентов_с_баллом_выше_7_5
FROM stud s
JOIN process p ON s.ID = p.stud_id
JOIN hours h ON p.hours_id = h.id
JOIN faculty f ON h.faculty_id = f.id
WHERE s.exm > 7.5
GROUP BY f.faculty_name, h.course
-- 14
SELECT
    f.faculty_name AS факультет,
    fo.form_name AS форма_обучения,
    COUNT(DISTINCT s.ID) AS количество_студентов_старше_45
FROM stud s
JOIN process p ON s.ID = p.stud_id
JOIN hours h ON p.hours_id = h.id
JOIN faculty f ON h.faculty_id = f.id
JOIN form fo ON h.form_id = fo.id
WHERE DATEDIFF(YEAR, s.br_date, GETDATE()) > 45
GROUP BY f.faculty_name, fo.form_name
-- 15
SELECT
    f.faculty_name AS факультет,
    fo.form_name AS форма_обучения,
    h.course AS курс,
    COUNT(DISTINCT s.ID) AS количество_студентов_младше_27
FROM stud s
JOIN process p ON s.ID = p.stud_id
JOIN hours h ON p.hours_id = h.id
JOIN faculty f ON h.faculty_id = f.id
JOIN form fo ON h.form_id = fo.id
WHERE DATEDIFF(YEAR, s.br_date, GETDATE()) < 27
GROUP BY f.faculty_name, fo.form_name, h.course
-- 16
SELECT
    f.faculty_name AS факультет,
    COUNT(DISTINCT s.ID) AS количество_студентов_на_С
FROM stud s
JOIN process p ON s.ID = p.stud_id
JOIN hours h ON p.hours_id = h.id
JOIN faculty f ON h.faculty_id = f.id
WHERE s.last_name LIKE 'С%'
GROUP BY f.faculty_name
-- подзапросы
-- 1
SELECT
    s.last_name + ' ' + s.f_name + ISNULL(' ' + s.s_name, '') AS студент,
    s.exm AS балл
FROM stud s
WHERE s.exm < 0.8 * (SELECT MAX(exm) FROM stud)
ORDER BY s.exm DESC
-- 2
SELECT
    s.last_name + ' ' + s.f_name + ISNULL(' ' + s.s_name, '') AS студент,
    s.exm AS балл
FROM stud s
WHERE s.exm = (SELECT MAX(exm) FROM stud)
-- 3
SELECT
    s.last_name + ' ' + s.f_name + ISNULL(' ' + s.s_name, '') AS студент
FROM stud s
JOIN process p ON s.ID = p.stud_id
JOIN hours h ON p.hours_id = h.id
JOIN faculty f ON h.faculty_id = f.id
WHERE f.faculty_name = (
    SELECT TOP 1 faculty_name
    FROM (
        SELECT f2.faculty_name, COUNT(DISTINCT s2.ID) AS cnt
        FROM stud s2
        JOIN process p2 ON s2.ID = p2.stud_id
        JOIN hours h2 ON p2.hours_id = h2.id
        JOIN faculty f2 ON h2.faculty_id = f2.id
        GROUP BY f2.faculty_name) t ORDER BY cnt DESC)
-- 4
SELECT
    s.last_name + ' ' + s.f_name + ISNULL(' ' + s.s_name, '') AS студент,
    f.faculty_name AS факультет,
    h.course AS курс,
    fo.form_name AS форма
FROM stud s
JOIN process p ON s.ID = p.stud_id
JOIN hours h ON p.hours_id = h.id
JOIN faculty f ON h.faculty_id = f.id
JOIN form fo ON h.form_id = fo.id
WHERE (f.faculty_name, h.course, fo.form_name) IN (
    SELECT
        f2.faculty_name,
        h2.course,
        fo2.form_name
    FROM hours h2
    JOIN faculty f2 ON h2.faculty_id = f2.id
    JOIN form fo2 ON h2.form_id = fo2.id
    WHERE NOT EXISTS (
        SELECT 1
        FROM stud s2
        JOIN process p2 ON s2.ID = p2.stud_id
        JOIN hours h3 ON p2.hours_id = h3.id
        WHERE h3.faculty_id = h2.faculty_id
          AND h3.form_id = h2.form_id
          AND h3.course = h2.course
          AND s2.s_name IS NULL))
-- 5
SELECT
    s2.last_name + ' ' + s2.f_name + ISNULL(' ' + s2.s_name, '') AS сокурсник,
    h.course AS курс
FROM stud s
JOIN process p ON s.ID = p.stud_id
JOIN hours h ON p.hours_id = h.id
JOIN stud s2
JOIN process p2 ON s2.ID = p2.stud_id
JOIN hours h2 ON p2.hours_id = h2.id
WHERE s.last_name = 'Ботяновский'
  AND h.course = h2.course
  AND s.ID <> s2.ID
-- 6
SELECT DISTINCT
    s.last_name + ' ' + s.f_name + ISNULL(' ' + s.s_name, '') AS студент,
    h.course AS курс
FROM stud s
JOIN process p ON s.ID = p.stud_id
JOIN hours h ON p.hours_id = h.id
WHERE h.course IN (
    SELECT h2.course
    FROM stud s2
    JOIN process p2 ON s2.ID = p2.stud_id
    JOIN hours h2 ON p2.hours_id = h2.id
    WHERE s2.last_name IN ('Зингель', 'Зайцева'))
-- 7
SELECT
    s.last_name + ' ' + s.f_name + ISNULL(' ' + s.s_name, '') AS студент,
    f.faculty_name AS факультет,
    h.course AS курс,
    fo.form_name AS форма
FROM stud s
JOIN process p ON s.ID = p.stud_id
JOIN hours h ON p.hours_id = h.id
JOIN faculty f ON h.faculty_id = f.id
JOIN form fo ON h.form_id = fo.id
WHERE (f.faculty_name, h.course, fo.form_name) IN (
    SELECT
        f2.faculty_name,
        h2.course,
        fo2.form_name
    FROM stud s2
    JOIN process p2 ON s2.ID = p2.stud_id
    JOIN hours h2 ON p2.hours_id = h2.id
    JOIN faculty f2 ON h2.faculty_id = f2.id
    JOIN form fo2 ON h2.form_id = fo2.id
    WHERE s2.s_name IS NULL
    GROUP BY f2.faculty_name, h2.course, fo2.form_name
    HAVING COUNT(DISTINCT s2.ID) > 1)
-- 8
SELECT
    s.last_name + ' ' + s.f_name AS иностранец,
    f.faculty_name AS факультет,
    h.course AS курс,
    (SELECT COUNT(DISTINCT s3.ID)
     FROM stud s3
     JOIN process p3 ON s3.ID = p3.stud_id
     JOIN hours h3 ON p3.hours_id = h3.id
     JOIN faculty f3 ON h3.faculty_id = f3.id
     WHERE f3.faculty_name = f.faculty_name
       AND h3.course = h.course) AS всего_студентов_на_потоке
FROM stud s
JOIN process p ON s.ID = p.stud_id
JOIN hours h ON p.hours_id = h.id
JOIN faculty f ON h.faculty_id = f.id
WHERE s.s_name IS NULL
-- процедуры
-- 1
CREATE OR ALTER PROCEDURE CountStudentsOnFacultyAndForm
    @faculty_name nvarchar(50),
    @form_name nvarchar(50)
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @cnt int
    SELECT @cnt = COUNT(DISTINCT s.ID)
    FROM stud s
    JOIN process p ON s.ID = p.stud_id
    JOIN hours h ON p.hours_id = h.id
    JOIN faculty f ON h.faculty_id = f.id
    JOIN form fo ON h.form_id = fo.id
    WHERE f.faculty_name = @faculty_name
      AND fo.form_name = @form_name
    IF @cnt IS NULL
        PRINT 'нет данных по указанному факультету и форме'
    ELSE
        PRINT 'количество студентов на факультете "' + @faculty_name + '" и форме "' + @form_name + '": ' + CAST(@cnt AS varchar(10))
END
-- 2
CREATE OR ALTER PROCEDURE GetSubjectsCount
    @fpk_subjects int OUTPUT,
    @fpm_subjects int OUTPUT,
    @total_subjects int OUTPUT,
    @identical_subjects int OUTPUT
AS
BEGIN
    SET NOCOUNT ON
    SELECT @fpk_subjects = COUNT(DISTINCT w.subj_id)
    FROM work w
    JOIN hours h ON w.hours_id = h.id
    JOIN faculty f ON h.faculty_id = f.id
    WHERE f.faculty_name = 'ФПК'
    SELECT @fpm_subjects = COUNT(DISTINCT w.subj_id)
    FROM work w
    JOIN hours h ON w.hours_id = h.id
    JOIN faculty f ON h.faculty_id = f.id
    WHERE f.faculty_name = 'ФПМ'
    SELECT @total_subjects = COUNT(DISTINCT subj_id)
    FROM work
    SELECT @identical_subjects = COUNT(DISTINCT su.id)
    FROM subj su
    WHERE EXISTS (
        SELECT 1
        FROM work w
        JOIN hours h ON w.hours_id = h.id
        JOIN faculty f ON h.faculty_id = f.id
        WHERE f.faculty_name = 'ФПК' AND w.subj_id = su.id)
    AND EXISTS (
        SELECT 1
        FROM work w
        JOIN hours h ON w.hours_id = h.id
        JOIN faculty f ON h.faculty_id = f.id
        WHERE f.faculty_name = 'ФПМ' AND w.subj_id = su.id)
    PRINT 'для ФПК читается ' + CAST(@fpk_subjects AS varchar(10)) +
          ' предметов, для ФПМ читается ' + CAST(@fpm_subjects AS varchar(10)) +
          ' предметов, всего ' + CAST(@total_subjects AS varchar(10)) +
          ' предметов (из которых идентичны ' + CAST(@identical_subjects AS varchar(10)) + ')'
END
-- 3
CREATE OR ALTER PROCEDURE AddStudentToFacultyAndForm
    @faculty_name nvarchar(50),
    @form_name nvarchar(50),
    @br_date date,
    @in_date date,
    @last_name nvarchar(25),
    @f_name nvarchar(25),
    @s_name nvarchar(25) = NULL
AS
BEGIN
    SET NOCOUNT ON
    DECLARE @hours_id int
    DECLARE @new_stud_id int
    SELECT TOP 1 @hours_id = h.id
    FROM hours h
    JOIN faculty f ON h.faculty_id = f.id
    JOIN form fo ON h.form_id = fo.id
    WHERE f.faculty_name = @faculty_name
      AND fo.form_name = @form_name
      AND h.course = 'Курс 1'
    IF @hours_id IS NULL
    BEGIN
        RAISERROR('Ошибка: указанной комбинации факультета, формы обучения и курса "Курс 1" не существует!', 16, 1)
        RETURN
    END
    INSERT INTO stud (last_name, f_name, s_name, br_date, in_date, exm)
    VALUES (@last_name, @f_name, @s_name, @br_date, @in_date, NULL)
    SET @new_stud_id = SCOPE_IDENTITY()
    INSERT INTO process (stud_id, hours_id)
    VALUES (@new_stud_id, @hours_id)
    PRINT 'студент ' + @last_name + ' ' + @f_name + ' успешно зачислен на факультет "' + @faculty_name +
          '" (форма "' + @form_name + '", курс 1). id студента: ' + CAST(@new_stud_id AS varchar(10))
END
-- функции
-- 1
CREATE OR ALTER FUNCTION GetCitizenship(@s_name nvarchar(25))
RETURNS nvarchar(20)
AS
BEGIN
    IF @s_name IS NULL
        RETURN 'иностранец'
    RETURN 'гражданин'
END
-- 2
CREATE OR ALTER FUNCTION GetTeacherLoad()
RETURNS TABLE
AS
RETURN
(SELECT t.last_name + ' ' + t.f_name + ISNULL(' ' + t.s_name, '') AS преподаватель, SUM(h.all_h) AS нагрузка_часов FROM teach t
    JOIN work w ON t.id = w.teach_id
    JOIN hours h ON w.hours_id = h.id
    GROUP BY t.last_name, t.f_name, t.s_name)
-- VIEW
-- 1
CREATE OR ALTER VIEW Students_FPK AS
SELECT
    s.last_name + ' ' + s.f_name + ISNULL(' ' + s.s_name, '') AS фио,
    h.course AS курс,
    fo.form_name AS форма_обучения
FROM stud s
JOIN process p ON s.ID = p.stud_id
JOIN hours h ON p.hours_id = h.id
JOIN faculty f ON h.faculty_id = f.id
JOIN form fo ON h.form_id = fo.id
WHERE f.faculty_name = 'ФПК'
-- 2
CREATE OR ALTER VIEW ZaocHours AS
SELECT
    f.faculty_name AS факультет,
    h.course AS курс,
    SUM(h.all_h) AS общие_часы
FROM hours h
JOIN faculty f ON h.faculty_id = f.id
JOIN form fo ON h.form_id = fo.id
WHERE fo.form_name = 'заочная'
GROUP BY f.faculty_name, h.course
-- 3
CREATE OR ALTER VIEW ExcellentStudents AS
SELECT
    f.faculty_name AS факультет,
    h.course AS курс,
    fo.form_name AS форма_обучения,
    COUNT(DISTINCT s.ID) AS количество_отличников
FROM stud s
JOIN process p ON s.ID = p.stud_id
JOIN hours h ON p.hours_id = h.id
JOIN faculty f ON h.faculty_id = f.id
JOIN form fo ON h.form_id = fo.id
WHERE s.exm > 8
GROUP BY f.faculty_name, h.course, fo.form_name
-- 4
CREATE OR ALTER VIEW WeakStudents AS
SELECT
    s.last_name + ' ' + s.f_name + ISNULL(' ' + s.s_name, '') AS студент,
    s.exm AS ср_балл,
    f.faculty_name AS факультет,
    h.course AS курс
FROM stud s
JOIN process p ON s.ID = p.stud_id
JOIN hours h ON p.hours_id = h.id
JOIN faculty f ON h.faculty_id = f.id
WHERE s.exm < 6
-- UNION
-- 1
SELECT
    t.last_name + ' ' + t.f_name + ISNULL(' ' + t.s_name, '') AS преподаватель,
    SUM(h.all_h) AS общее_количество_часов,
    CASE
        WHEN SUM(h.all_h) > 450 THEN '20%'
        WHEN SUM(h.all_h) > 300 THEN '10%'
        ELSE '0%'
    END AS надбавка
FROM teach t
JOIN work w ON t.id = w.teach_id
JOIN hours h ON w.hours_id = h.id
GROUP BY t.last_name, t.f_name, t.s_name
ORDER BY SUM(h.all_h) DESC
-- 2
SELECT
    last_name + ' ' + f_name + ISNULL(' ' + s_name, '') AS фио,
    CASE WHEN s_name IS NOT NULL THEN 'РБ' ELSE 'иностранное' END AS гражданство,
    'студент' AS тип
FROM stud
UNION ALL
SELECT
    last_name + ' ' + f_name + ISNULL(' ' + s_name, ''),
    CASE WHEN s_name IS NOT NULL THEN 'РБ' ELSE 'иностранное' END,
    'преподаватель'
FROM teach
ORDER BY фио
-- 3
SELECT last_name + ' ' + f_name + ISNULL(' ' + s_name, '') AS преподаватель
FROM teach t
JOIN work w ON t.id = w.teach_id
JOIN hours h ON w.hours_id = h.id
JOIN faculty f ON h.faculty_id = f.id
WHERE f.faculty_name = 'ФПК'
INTERSECT
SELECT last_name + ' ' + f_name + ISNULL(' ' + s_name, '')
FROM teach t
JOIN work w ON t.id = w.teach_id
JOIN hours h ON w.hours_id = h.id
JOIN faculty f ON h.faculty_id = f.id
WHERE f.faculty_name = 'ФПМ'
-- 4
SELECT last_name + ' ' + f_name + ISNULL(' ' + s_name, '') AS преподаватель
FROM teach t
JOIN work w ON t.id = w.teach_id
JOIN hours h ON w.hours_id = h.id
JOIN faculty f ON h.faculty_id = f.id
WHERE f.faculty_name = 'ФПК'
EXCEPT
SELECT last_name + ' ' + f_name + ISNULL(' ' + s_name, '')
FROM teach t
JOIN work w ON t.id = w.teach_id
JOIN hours h ON w.hours_id = h.id
JOIN faculty f ON h.faculty_id = f.id
WHERE f.faculty_name = 'ФПМ'
-- 5
SELECT 'студентов ' + CAST(COUNT(*) AS varchar(10)) AS итог
FROM stud
UNION ALL
SELECT 'преподавателей ' + CAST(COUNT(*) AS varchar(10))
FROM teach
UNION ALL
SELECT 'всего человек ' + CAST((SELECT COUNT(*) FROM stud) + (SELECT COUNT(*) FROM teach) AS varchar(10))