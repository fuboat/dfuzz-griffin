select distinct 
  subq_0.c4 as c0, 
  subq_0.c5 as c1, 
  ref_1.ttt as c2, 
  nullif((select student_id2 from students)
      ,
    subq_0.c5) as c3
from 
  students3 as ref_0
    inner join students3 as ref_1
      right join (select  
            ref_3.student_id2 as c0, 
            ref_5.student_id4 as c1, 
            ref_5.xxxxxxxx as c2, 
            ref_3.student_id3 as c3, 
            ref_5.ttt as c4, 
            ref_2.student_id as c5, 
            ref_4.student_id as c6, 
            ref_4.student_id as c7, 
            ref_4.student_id2 as c8, 
            ref_5.ttt as c9, 
            ref_5.student_id4 as c10, 
            ref_2.student_id as c11
          from 
            students as ref_2
              right join students as ref_3
                  inner join students as ref_4
                  on ((1<>1))
                inner join students3 as ref_5
                on (ref_4.student_id3 /
-- 1585584545
 ref_5.xxxxxxxx)
              on (ref_5.xxxxxxxx *
-- 185402260
 58)
          where (ref_4.student_id3 is not NULL) 
            or ((ref_5.ttt XOR
-- 617983534
 ref_5.ttt) 
              or (ref_4.student_id =
-- 1469703419
 ref_4.student_id2))) as subq_0
      on (ref_1.student_id4 = subq_0.c0 )
    on ((select xxxxxxxx from students3)
           XOR
-- 511574682
 subq_0.c9)
where VALUES
-- 915427417
(
    ref_0.ttt) ^
-- 1320235362
 ref_1.xxxxxxxx