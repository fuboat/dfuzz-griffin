select  
  nullif(subq_0.c6,
    subq_0.c6) as c0, 
  (select xxxxxxxx from students3)
     as c1
from 
  (select  
        ref_1.student_id3 as c0, 
        21 as c1, 
        ref_1.student_id as c2, 
        ref_2.student_id4 as c3, 
        ref_0.student_id as c4, 
        ref_1.student_id3 as c5, 
        ref_0.student_id3 as c6, 
        ref_1.student_id as c7, 
        ref_0.student_id as c8, 
        ref_1.student_id as c9, 
        ref_2.ttt as c10, 
        ref_1.student_id2 as c11
      from 
        students as ref_0
            inner join students as ref_1
            on (ref_1.student_id2 =
-- 780821396
 null)
          left join students3 as ref_2
          on (ref_2.xxxxxxxx ^
-- 2073785404
 ref_0.student_id)
      where ref_0.student_id3 LIKE
-- 1407392292
 null) as subq_0
where nullif(case when (1=1) then coalesce((select xxxxxxxx from students3)
          ,
        (select xxxxxxxx from students3)
          ) else coalesce((select xxxxxxxx from students3)
          ,
        (select xxxxxxxx from students3)
          ) end
      ,
    VALUES
-- 326127303
(
      subq_0.c4)) >=
-- 1415505363
 case when subq_0.c10 ||
-- 1124311574
 24 then nullif((select xxxxxxxx from students3)
        ,
      LEFT
-- 103822254
(
        subq_0.c8,
        subq_0.c10)) else nullif((select xxxxxxxx from students3)
        ,
      LEFT
-- 103822254
(
        subq_0.c8,
        subq_0.c10)) end
    