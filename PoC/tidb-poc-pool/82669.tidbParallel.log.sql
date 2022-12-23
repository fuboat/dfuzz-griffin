select  
  subq_0.c0 as c0, 
  (select student_id from students)
     as c1, 
  subq_0.c3 as c2, 
  70 as c3, 
  subq_0.c3 as c4, 
  subq_0.c0 as c5, 
  subq_0.c3 as c6
from 
  (select  
        ref_2.ttt as c0, 
        ref_3.student_id3 as c1, 
        ref_3.student_id3 as c2, 
        ref_2.ttt as c3
      from 
        students as ref_0
              left join students as ref_1
              on (ref_1.student_id3 MOD
-- 460431190
 ref_0.student_id2)
            left join students3 as ref_2
            on (ref_2.xxxxxxxx ||
-- 766004082
 ref_2.student_id4)
          right join students as ref_3
          on (ref_0.student_id3 = ref_3.student_id )
      where (1=1)) as subq_0
where subq_0.c1 >=
-- 1209026776
 case when subq_0.c1 ||
-- 1126737257
 VALUES
-- 157100161
(
        subq_0.c2) then nullif(JSON_OBJECT
-- 1291248359
(
        subq_0.c3,
        (select xxxxxxxx from students3)
          ),
      null) else nullif(JSON_OBJECT
-- 1291248359
(
        subq_0.c3,
        (select xxxxxxxx from students3)
          ),
      null) end
    