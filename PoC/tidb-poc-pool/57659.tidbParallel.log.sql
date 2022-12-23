select  
  subq_0.c0 as c0, 
  (select xxxxxxxx from students3)
     as c1, 
  subq_0.c0 as c2, 
  30 as c3
from 
  (select  
        ref_4.student_id4 as c0
      from 
        students as ref_0
            inner join students as ref_1
              inner join students as ref_2
              on (null >=
-- 1277849958
 (select xxxxxxxx from students3)
                    )
            on (null XOR
-- 553160358
 null)
          left join students3 as ref_3
            left join students3 as ref_4
            on (ref_4.student_id4 >=
-- 1329132133
 (select student_id from students)
                  )
          on ((select student_id from students)
                 /
-- 1789366143
 ref_1.student_id)
      where ref_3.xxxxxxxx ||
-- 292423943
 VALUES
-- 335635625
(
          ref_0.student_id3)) as subq_0
where (select student_id4 from students3)
     is NULL