select  
  ref_5.student_id as c0, 
  subq_1.c0 as c1, 
  ref_6.student_id3 as c2, 
  (select student_id2 from students)
     as c3, 
  ref_5.student_id3 as c4, 
  subq_0.c0 as c5, 
  subq_0.c4 as c6
from 
  (select  
            (select ttt from students3)
               as c0, 
            ref_0.xxxxxxxx as c1, 
            ref_0.ttt as c2, 
            ref_0.xxxxxxxx as c3, 
            ref_0.ttt as c4
          from 
            students3 as ref_0
          where (1=1)) as subq_0
      inner join (select  
            ref_2.student_id2 as c0, 
            ref_3.student_id4 as c1
          from 
            students3 as ref_1
              right join students as ref_2
                right join students3 as ref_3
                  inner join students as ref_4
                  on ((1=1))
                on (ref_3.xxxxxxxx is NULL)
              on ((1=1))
          where (1=1)) as subq_1
      on (subq_0.c1 is not NULL)
    inner join students as ref_5
      inner join students as ref_6
      on (ref_5.student_id3 is NULL)
    on (subq_1.c1 MOD
-- 1030397210
 subq_0.c2)
where VALUES
-- 1251582358
(
    subq_0.c3) ^
-- 122384560
 subq_0.c4