select  
  ref_1.student_id as c0, 
  subq_2.c0 as c1, 
  nullif(subq_0.c0,
    subq_0.c0) as c2, 
  40 as c3
from 
  (select  
          ref_0.xxxxxxxx as c0
        from 
          students3 as ref_0
        where ref_0.student_id4 =
-- 777959587
 ref_0.ttt) as subq_0
    inner join students as ref_1
        right join (select  
              ref_2.student_id3 as c0, 
              ref_2.student_id3 as c1
            from 
              students as ref_2
            where (select xxxxxxxx from students3)
                 >
-- 1117248527
 (select xxxxxxxx from students3)
                ) as subq_1
        on (ref_1.student_id2 = subq_1.c0 )
      right join (select  
            ref_3.ttt as c0
          from 
            students3 as ref_3
              inner join students3 as ref_4
              on (ref_3.student_id4 <=
-- 1674286585
 (select student_id from students)
                    )
          where (ref_4.ttt |
-- 1883271621
 ref_3.ttt) 
            and (23 is not NULL)) as subq_2
      on (((select xxxxxxxx from students3)
               MOD
-- 2145683577
 subq_1.c1) 
          or ((subq_1.c0 XOR
-- 954330691
 ref_1.student_id2) 
            and (ref_1.student_id &
-- 1147527678
 (select student_id4 from students3)
                )))
    on ((1=1))
where VALUES
-- 1294867516
(
    subq_2.c0) >
-- 1117248527
 subq_0.c0