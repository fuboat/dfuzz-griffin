select  
  subq_2.c1 as c0
from 
  students as ref_0
      right join (select  
            ref_1.ttt as c0, 
            ref_3.student_id as c1, 
            ref_3.student_id2 as c2, 
            ref_1.xxxxxxxx as c3
          from 
            students3 as ref_1
              inner join students as ref_2
                inner join students as ref_3
                on (ref_2.student_id3 <=
-- 1335354340
 null)
              on (ref_1.ttt &&
-- 1330573317
 ref_1.xxxxxxxx)
          where ref_2.student_id3 %
-- 1734575198
 ref_1.ttt) as subq_0
      on (((select student_id2 from students)
               is not NULL) 
          or ((select xxxxxxxx from students3)
               is not NULL))
    right join (select  
            ref_4.xxxxxxxx as c0, 
            ref_4.xxxxxxxx as c1, 
            (select xxxxxxxx from students3)
               as c2, 
            ref_4.ttt as c3, 
            ref_4.ttt as c4, 
            ref_4.xxxxxxxx as c5, 
            ref_4.xxxxxxxx as c6, 
            ref_4.student_id4 as c7, 
            ref_4.xxxxxxxx as c8, 
            ref_4.student_id4 as c9, 
            ref_4.xxxxxxxx as c10, 
            ref_4.ttt as c11, 
            ref_4.student_id4 as c12
          from 
            students3 as ref_4
          where ref_4.ttt LIKE
-- 1144278050
 ref_4.student_id4) as subq_1
      left join (select  
            ref_5.student_id2 as c0, 
            85 as c1, 
            ref_5.student_id3 as c2, 
            ref_5.student_id3 as c3, 
            ref_5.student_id as c4
          from 
            students as ref_5
          where ref_5.student_id3 MOD
-- 337453826
 (select xxxxxxxx from students3)
              ) as subq_2
      on (subq_1.c1 /
-- 1789366143
 null)
    on (subq_2.c1 *
-- 378409503
 (select ttt from students3)
          )
where case when ((1<>1)) 
      and (subq_2.c2 is NULL) then VALUES
-- 2050211136
(
      subq_2.c2) else VALUES
-- 2050211136
(
      subq_2.c2) end
     AND
-- 484238046
 subq_1.c11