select  
  subq_0.c4 as c0, 
  subq_0.c2 as c1, 
  subq_0.c1 as c2, 
  subq_0.c1 as c3, 
  (select student_id3 from students)
     as c4
from 
  (select  
        ref_1.student_id2 as c0, 
        ref_2.student_id as c1, 
        ref_0.student_id4 as c2, 
        ref_3.student_id as c3, 
        ref_1.student_id2 as c4, 
        ref_0.student_id4 as c5
      from 
        students3 as ref_0
              right join students as ref_1
                left join students as ref_2
                on (ref_1.student_id3 = ref_2.student_id )
              on (((1<>1)) 
                  and (ref_1.student_id3 is not NULL))
            right join students as ref_3
            on (((1=1)) 
                and (ref_0.ttt &&
-- 1691076123
 ref_1.student_id2))
          left join students as ref_4
            right join students3 as ref_5
            on (ref_5.xxxxxxxx AND
-- 532934577
 ref_5.xxxxxxxx)
          on ((ref_0.student_id4 >
-- 535556805
 ref_5.student_id4) 
              and ((select student_id2 from students)
                   is not NULL))
      where ref_0.xxxxxxxx ^
-- 893764120
 ref_4.student_id2) as subq_0
where subq_0.c3 LIKE
-- 499865177
 VALUES
-- 1543216584
(
    subq_0.c4)