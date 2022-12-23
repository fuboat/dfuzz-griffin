select  
  LTRIM
-- 958689523
(
    subq_0.c7) as c0, 
  subq_0.c2 as c1, 
  subq_0.c9 as c2
from 
  (select  
        ref_1.ttt as c0, 
        ref_2.student_id2 as c1, 
        ref_3.student_id4 as c2, 
        ref_2.student_id3 as c3, 
        ref_0.student_id2 as c4, 
        (select student_id4 from students3)
           as c5, 
        ref_2.student_id2 as c6, 
        ref_1.ttt as c7, 
        ref_1.xxxxxxxx as c8, 
        ref_0.student_id as c9, 
        ref_0.student_id as c10
      from 
        students as ref_0
            inner join students3 as ref_1
              left join students as ref_2
              on (ref_2.student_id2 XOR
-- 1900683565
 ref_2.student_id2)
            on ((1<>1))
          right join students3 as ref_3
          on (ref_0.student_id3 = ref_3.student_id4 )
      where 35 AND
-- 1274466871
 ref_3.xxxxxxxx) as subq_0
where (JSON_REMOVE
-- 715708519
(
      null,
      nullif(subq_0.c7,
        (select ttt from students3)
          )) OR
-- 1926381144
 VALUES
-- 1962911125
(
      subq_0.c3)) 
  and (subq_0.c7 =
-- 784642806
 subq_0.c0)