
Q1
create table departments(
 department_id int unsigned auto_increment primary key,
 name varchar(20) not null,
 created_id timestamp default current_timestamp,
 updated_at timestamp default current_timestamp on update current_timestamp
);

alter table departments rename column created_id to created_at;


Q2
alter table people add department_id int unsigned after email;


Q3
・departmentsテーブルのレコードの追加
insert into departments (department_id, name)
values
('1', '営業'),
('2', '開発'),
('3', '経理'),
('4', '人事'),
('5', '情報システム');

・peopleテーブルのレコードの追加
insert into people (person_id, name, department_id, age, gender)
values
('11', '岡山たろう', '1', '30', '1'),
('12', '倉敷よしこ', '2', '40', '2'),
('13', '高梁いちろう', '3', '50', '1'),
('14', '浅口よしえ', '4', '25', '2'),
('15', '笠岡まさき', '1', '35', '1'),
('16', '真庭えみ', '2', '45', '2'),
('17', '玉野じろう', '5', '80', '1'),
('18', '津山うめ', '2', '20', '2'),
('19', '美咲けん', '1', '16', '1'),
('20', '鏡野たまこ', '2', '75', '2');


・reportテーブルのレコード追加
insert into reports (person_id, content)
values
('11', '営業から開発にうつりたい'),
('12', '開発だけで生活していく'),
('13', 'お寿司が食べたくなってきた'),
('14', '面接1日10件対応しました'),
('15', 'お試し期間終了が近づきました'),
('16', 'データベースの課題取り組み中'),
('17', 'コンピューターの使い方が分からない'),
('18', '残業代申請フォーマット'),
('19', '自動車免許取得中です'),
('13', '塩むすび1つ500円の時代');


Q4
update people set department_id = '1' where person_id = 1;
update people set department_id = '2' where person_id = 2;
update people set department_id = '3' where person_id = 3;
update people set department_id = '4' where person_id = 4;
update people set department_id = '5' where person_id = 6;


Q5
select name, age from people where gender = 1 order by age desc;


Q6
SELECT
  `name`, `email`, `age`
FROM
  `people`
WHERE
  `department_id` = 1
ORDER BY
  `created_at`;

・peopleテーブルの部署IDが営業(1)の名前、メールアドレス、年齢の3つのカラムを作成日時を基準として昇順にレコードを並び替えて取得。


Q7
select name from people 
where (age between 20 and 29 and gender = 2) or (age between 40 and 49 and gender = 1);


Q8
select * from people 
where (gender = 2) and (department_id = 2) order by age asc;


Q9
select avg(age) as average_age from people 
where gender = 2 and department_id = 2;


Q10
select  p.name, d.name, r.content
from people p join  reports r using (person_id)
join departments d using (department_id);


Q11
select  p.name from people p 
left outer join  reports r using (person_id) where r.person_id is null;



