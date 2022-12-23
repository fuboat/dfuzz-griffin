select  
  subq_0.c2 as c0, 
  ref_3.xxxxxxxx as c1, 
  subq_1.c0 as c2, 
  ref_0.student_id as c3, 
  ref_3.student_id4 as c4, 
  nullif(ref_0.student_id3,
    ref_1.student_id2) as c5, 
  subq_0.c2 as c6, 
  ref_1.student_id2 as c7, 
  case when ref_0.student_id2 is NULL then nullif(ref_1.student_id,
      subq_0.c3) else nullif(ref_1.student_id,
      subq_0.c3) end
     as c8, 
  ref_3.ttt as c9
from 
  students as ref_0
        left join students as ref_1
          left join (select  
                ref_2.student_id2 as c0, 
                ref_2.student_id2 as c1, 
                ref_2.student_id3 as c2, 
                ref_2.student_id as c3
              from 
                students as ref_2
              where (1=1)) as subq_0
          on (null MOD
-- 358532290
 (select xxxxxxxx from students3)
                )
        on (ref_1.student_id |
-- 272020127
 ref_0.student_id3)
      right join students3 as ref_3
      on ((1<>1))
    right join (select  
          ref_4.ttt as c0
        from 
          students3 as ref_4
        where ref_4.student_id4 <
-- 2027907669
 ref_4.student_id4) as subq_1
    on (VALUES
-- 1001271361
(
          ref_3.ttt) <>
-- 1295166342
 ref_3.xxxxxxxx)
where subq_1.c0 <>
-- 2058657199
 ref_3.ttt