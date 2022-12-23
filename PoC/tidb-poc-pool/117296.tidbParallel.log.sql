select  
  subq_0.c0 as c0
from 
  (select  
          72 as c0
        from 
          students3 as ref_0
            right join students as ref_1
                inner join students3 as ref_2
                on (ref_1.student_id2 = ref_2.student_id4 )
              right join students3 as ref_3
                  right join students as ref_4
                  on (((ref_4.student_id3 >
-- 789797141
 ref_4.student_id3) 
                        or (ref_4.student_id <
-- 338872657
 ref_3.ttt)) 
                      and (ref_3.ttt OR
-- 1765097602
 (select xxxxxxxx from students3)
                          ))
                right join students as ref_5
                on ((select student_id3 from students)
                       is NULL)
              on ((ref_3.ttt &&
-- 1659510631
 ref_3.xxxxxxxx) 
                  or (ref_5.student_id2 <=
-- 687579920
 ref_3.xxxxxxxx))
            on ((((1<>1)) 
                  or (ref_0.ttt ||
-- 1355970409
 null)) 
                and (ref_4.student_id2 is not NULL))
        where VALUES
-- 145760099
(
            ref_3.student_id4) !=
-- 369618236
 ref_2.ttt) as subq_0
    inner join students3 as ref_6
    on ((ref_6.ttt is not NULL) 
        and ((ref_6.xxxxxxxx ||
-- 189577091
 ref_6.ttt) 
          and ((1=1))))
where (ref_6.ttt is NULL) 
  and ((subq_0.c0 !=
-- 299872531
 ref_6.xxxxxxxx) 
    and (ref_6.student_id4 AND
-- 661625290
 ref_6.xxxxxxxx))