select  
  subq_0.c0 as c0, 
  (select student_id2 from students)
     as c1, 
  coalesce(subq_0.c1,
    subq_0.c1) as c2, 
  subq_0.c1 as c3, 
  subq_0.c0 as c4, 
  subq_0.c0 as c5, 
  subq_0.c0 as c6, 
  subq_0.c1 as c7, 
  3 as c8
from 
  (select  
        ref_1.student_id3 as c0, 
        ref_3.ttt as c1
      from 
        students3 as ref_0
          right join students as ref_1
              right join students as ref_2
              on (ref_2.student_id2 is NULL)
            inner join students3 as ref_3
            on (ref_3.ttt <>
-- 1798003979
 ref_3.ttt)
          on (ref_0.student_id4 = ref_2.student_id )
      where ((ref_0.ttt !=
-- 990784207
 ref_3.xxxxxxxx) 
          and (((1=1)) 
            or (64 >=
-- 268323726
 ref_3.xxxxxxxx))) 
        or (ref_0.student_id4 *
-- 1134550627
 ref_3.xxxxxxxx)) as subq_0
where VALUES
-- 64143910
(
    subq_0.c0) >=
-- 1555917759
 subq_0.c0