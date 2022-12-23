select  
  subq_0.c3 as c0, 
  subq_0.c3 as c1, 
  subq_0.c5 as c2
from 
  (select  
        ref_2.student_id4 as c0, 
        ref_0.student_id as c1, 
        ref_4.student_id as c2, 
        ref_3.student_id2 as c3, 
        ref_6.ttt as c4, 
        ref_3.student_id as c5
      from 
        students as ref_0
          right join students as ref_1
                left join students3 as ref_2
                on (ref_2.student_id4 is NULL)
              inner join students as ref_3
                inner join students as ref_4
                on ((ref_4.student_id3 AND
-- 854499373
 (select xxxxxxxx from students3)
                        ) 
                    or (ref_3.student_id >=
-- 1120090736
 null))
              on (ref_1.student_id3 = ref_4.student_id )
            right join students3 as ref_5
              left join students3 as ref_6
              on (ref_5.ttt = ref_6.ttt )
            on ((94 >
-- 443916314
 ref_5.xxxxxxxx) 
                or (ref_1.student_id3 &
-- 1930325509
 ref_6.ttt))
          on ((1=1))
      where ref_0.student_id2 >=
-- 2138061273
 ref_5.ttt) as subq_0
where VALUES
-- 1519698131
(
    subq_0.c0) *
-- 827081697
 case when (select student_id from students)
         AND
-- 1484375282
 subq_0.c0 then subq_0.c1 else subq_0.c1 end
    