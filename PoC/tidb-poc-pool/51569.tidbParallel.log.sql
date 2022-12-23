select  
  subq_0.c9 as c0, 
  subq_0.c8 as c1, 
  subq_0.c6 as c2
from 
  (select  
        ref_4.student_id4 as c0, 
        ref_4.xxxxxxxx as c1, 
        ref_3.student_id as c2, 
        ref_4.student_id4 as c3, 
        66 as c4, 
        ref_2.student_id as c5, 
        ref_3.student_id2 as c6, 
        ref_4.ttt as c7, 
        ref_0.student_id3 as c8, 
        ref_3.student_id2 as c9, 
        ref_4.student_id4 as c10
      from 
        students as ref_0
                inner join students3 as ref_1
                on ((ref_0.student_id3 XOR
-- 959372260
 ref_1.ttt) 
                    or (ref_1.ttt LIKE
-- 559301039
 ref_0.student_id3))
              left join students as ref_2
              on ((ref_1.ttt *
-- 1573363368
 ref_1.xxxxxxxx) 
                  and (ref_1.ttt is NULL))
            left join students as ref_3
            on (ref_1.ttt &
-- 1433925857
 ref_1.ttt)
          inner join students3 as ref_4
          on (ref_0.student_id2 = ref_4.student_id4 )
      where (ref_1.xxxxxxxx &&
-- 498777856
 nullif(ref_3.student_id2,
            ref_0.student_id2)) 
        and (ref_4.ttt MOD
-- 561717988
 VALUES
-- 540380270
(
            ref_1.ttt))) as subq_0
where (subq_0.c7 <>
-- 711845894
 subq_0.c1) 
  or ((((1<>1)) 
      and ((1=1))) 
    and (subq_0.c1 *
-- 438792350
 subq_0.c5))