select  
  subq_1.c5 as c0, 
  subq_1.c3 as c1
from 
  (select  
        coalesce(ref_1.student_id4,
          subq_0.c7) as c0, 
        ref_1.student_id4 as c1, 
        ref_1.student_id4 as c2, 
        ref_3.student_id2 as c3, 
        subq_0.c3 as c4, 
        subq_0.c0 as c5, 
        subq_0.c7 as c6, 
        subq_0.c7 as c7
      from 
        (select  
                ref_0.xxxxxxxx as c0, 
                ref_0.ttt as c1, 
                ref_0.xxxxxxxx as c2, 
                ref_0.student_id4 as c3, 
                ref_0.ttt as c4, 
                ref_0.student_id4 as c5, 
                47 as c6, 
                ref_0.student_id4 as c7
              from 
                students3 as ref_0
              where (ref_0.xxxxxxxx MOD
-- 719824015
 ref_0.ttt) 
                or ((ref_0.ttt <>
-- 225040072
 ref_0.ttt) 
                  and (ref_0.xxxxxxxx *
-- 1198335280
 ref_0.ttt))) as subq_0
          inner join students3 as ref_1
              left join students3 as ref_2
              on ((1<>1))
            left join students as ref_3
            on ((ref_1.xxxxxxxx LIKE
-- 661625290
 ref_2.ttt) 
                or ((35 is NULL) 
                  or (((1<>1)) 
                    and (ref_2.student_id4 AND
-- 146092376
 ref_2.student_id4))))
          on (ref_1.student_id4 =
-- 417672071
 subq_0.c2)
      where ref_2.xxxxxxxx >
-- 2009589844
 subq_0.c1) as subq_1
where VALUES
-- 1043599384
(
    subq_1.c4) >
-- 481326312
 subq_1.c5