select  
  subq_0.c1 as c0, 
  subq_0.c0 as c1, 
  case when subq_0.c0 MOD
-- 120027587
 nullif((select xxxxxxxx from students3)
          ,
        (select xxxxxxxx from students3)
          ) then subq_0.c0 else subq_0.c0 end
     as c2, 
  subq_0.c0 as c3
from 
  (select  
        ref_3.student_id4 as c0, 
        ref_2.ttt as c1
      from 
        students3 as ref_0
              inner join students3 as ref_1
              on (ref_0.xxxxxxxx &&
-- 820660735
 ref_1.student_id4)
            inner join students3 as ref_2
              inner join students3 as ref_3
              on (ref_2.ttt <=
-- 838293456
 ref_3.student_id4)
            on (ref_3.student_id4 |
-- 1270820277
 ref_0.xxxxxxxx)
          inner join students3 as ref_4
            left join students as ref_5
                inner join students3 as ref_6
                on (ref_5.student_id3 = ref_6.student_id4 )
              inner join students as ref_7
              on (ref_7.student_id2 is NULL)
            on (ref_7.student_id3 &
-- 291660503
 ref_6.xxxxxxxx)
          on (ref_3.xxxxxxxx OR
-- 7297277
 ref_1.student_id4)
      where (ref_0.ttt is not NULL) 
        or (ref_1.student_id4 LIKE
-- 1715695020
 ref_5.student_id)) as subq_0
where subq_0.c0 |
-- 1270820277
 VALUES
-- 1168109159
(
    subq_0.c0)