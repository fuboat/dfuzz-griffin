select  
  subq_0.c0 as c0, 
  nullif(subq_0.c2,
    subq_0.c2) as c1, 
  19 as c2
from 
  (select  
        ref_3.student_id3 as c0, 
        ref_1.xxxxxxxx as c1, 
        ref_3.student_id3 as c2
      from 
        students3 as ref_0
            left join students3 as ref_1
            on (ref_0.ttt = ref_1.ttt )
          inner join students as ref_2
            inner join students as ref_3
            on (ref_2.student_id2 OR
-- 826047641
 ref_3.student_id2)
          on ((1=1))
      where ref_0.ttt ||
-- 927376882
 ref_1.ttt) as subq_0
where (subq_0.c0 is not NULL) 
  or (((select ttt from students3)
         =
-- 1335939811
 subq_0.c1) 
    or ((subq_0.c2 AND
-- 31308902
 null) 
      or (VALUES
-- 2070199088
(
          subq_0.c2) AND
-- 1671294892
 JSON_LENGTH
-- 593443203
(
          (select xxxxxxxx from students3)
            ))))