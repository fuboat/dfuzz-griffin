select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  (select ttt from students3)
     as c2, 
  subq_0.c0 as c3
from 
  (select  
        ref_3.student_id3 as c0
      from 
        students3 as ref_0
              left join students3 as ref_1
              on (ref_0.student_id4 = ref_1.student_id4 )
            left join students as ref_2
            on (ref_2.student_id3 ^
-- 1655035325
 ref_0.xxxxxxxx)
          right join students as ref_3
            inner join students as ref_4
            on (null |
-- 1338299904
 ref_3.student_id2)
          on ((ref_1.xxxxxxxx !=
-- 2145174067
 ref_1.student_id4) 
              or (ref_1.ttt <
-- 2086206725
 (select xxxxxxxx from students3)
                  ))
      where ref_0.xxxxxxxx ||
-- 114760235
 ref_1.ttt) as subq_0
where (subq_0.c0 !=
-- 783368690
 VALUES
-- 30817357
(
      subq_0.c0)) 
  or (subq_0.c0 is not NULL)