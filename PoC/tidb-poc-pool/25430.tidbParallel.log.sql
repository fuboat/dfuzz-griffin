select  
  coalesce(ref_2.xxxxxxxx,
    ref_0.xxxxxxxx) as c0
from 
  students3 as ref_0
      left join students as ref_1
      on (ref_0.ttt &&
-- 207069206
 ref_1.student_id3)
    left join students3 as ref_2
        right join (select  
              ref_3.student_id as c0, 
              ref_3.student_id as c1, 
              ref_3.student_id as c2, 
              ref_3.student_id as c3
            from 
              students as ref_3
            where ref_3.student_id3 is NULL) as subq_0
        on (ref_2.xxxxxxxx =
-- 782070222
 ref_2.xxxxxxxx)
      right join students as ref_4
        right join (select  
              ref_7.student_id3 as c0, 
              ref_6.student_id4 as c1, 
              ref_6.student_id4 as c2, 
              1 as c3, 
              ref_6.student_id4 as c4, 
              ref_5.student_id2 as c5, 
              ref_6.student_id4 as c6
            from 
              students as ref_5
                left join students3 as ref_6
                  inner join students as ref_7
                  on (ref_6.ttt is not NULL)
                on (ref_5.student_id2 = ref_6.student_id4 )
            where ref_5.student_id2 is not NULL) as subq_1
        on (subq_1.c4 *
-- 1740760287
 null)
      on ((((1=1)) 
            and (((ref_2.xxxxxxxx <
-- 405121422
 ref_2.xxxxxxxx) 
                and (ref_2.ttt XOR
-- 286657780
 ref_4.student_id2)) 
              and (subq_0.c0 ||
-- 480226227
 ref_2.xxxxxxxx))) 
          and (subq_1.c1 <>
-- 517681212
 subq_0.c2))
    on ((ref_2.ttt >=
-- 1826652348
 ref_0.xxxxxxxx) 
        and (ref_2.ttt is not NULL))
where VALUES
-- 1013810928
(
    ref_2.ttt) %
-- 1771747454
 ref_0.xxxxxxxx