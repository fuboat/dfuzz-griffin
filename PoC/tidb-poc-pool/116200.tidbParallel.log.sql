select  
  LOG
-- 783175739
(
    subq_0.c1,
    subq_0.c1) as c0, 
  nullif(nullif(subq_0.c1,
      subq_0.c1),
    subq_0.c1) as c1, 
  subq_0.c0 as c2, 
  subq_0.c1 as c3, 
  subq_0.c0 as c4, 
  subq_0.c0 as c5
from 
  (select  
        17 as c0, 
        ref_1.ttt as c1
      from 
        students3 as ref_0
              left join students3 as ref_1
              on (ref_0.xxxxxxxx <=
-- 238962600
 ref_1.student_id4)
            left join students as ref_2
            on (ref_0.ttt =
-- 1057467587
 (select xxxxxxxx from students3)
                  )
          inner join students as ref_3
            inner join students3 as ref_4
            on (ref_3.student_id = ref_4.student_id4 )
          on (ref_3.student_id &&
-- 221558440
 ref_2.student_id2)
      where ref_2.student_id2 is NULL) as subq_0
where (coalesce(coalesce((select xxxxxxxx from students3)
          ,
        null),
      (select xxxxxxxx from students3)
        ) LIKE
-- 402903177
 (select xxxxxxxx from students3)
      ) 
  or (VALUES
-- 280707300
(
      subq_0.c1) ||
-- 927376882
 WEEK
-- 962564682
(
      subq_0.c1,
      null))