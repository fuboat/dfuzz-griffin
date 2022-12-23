select  
  subq_0.c2 as c0, 
  subq_0.c1 as c1
from 
  (select  
        (select student_id3 from students)
           as c0, 
        (select student_id4 from students3)
           as c1, 
        ref_4.student_id3 as c2, 
        ref_4.student_id2 as c3, 
        ref_0.xxxxxxxx as c4, 
        ref_0.ttt as c5, 
        22 as c6
      from 
        students3 as ref_0
          right join students as ref_1
            right join students as ref_2
                inner join students as ref_3
                on ((select xxxxxxxx from students3)
                       XOR
-- 1204275569
 null)
              inner join students as ref_4
              on (ref_2.student_id2 = ref_4.student_id )
            on (ref_2.student_id is NULL)
          on (ref_0.xxxxxxxx <>
-- 1057418418
 ref_0.ttt)
      where ref_0.ttt |
-- 1931513970
 ref_0.ttt) as subq_0
where (subq_0.c3 is NULL) 
  and (subq_0.c5 |
-- 1931513970
 AES_ENCRYPT
-- 1370973813
(
      nullif(VALUES
-- 1612071710
(
          subq_0.c4),
        subq_0.c3),
      (select student_id4 from students3)
        ))