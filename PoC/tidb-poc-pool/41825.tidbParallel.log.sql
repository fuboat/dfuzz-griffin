select  
  subq_0.c0 as c0
from 
  (select  
          ref_0.student_id3 as c0, 
          (select student_id2 from students)
             as c1, 
          ref_1.student_id2 as c2, 
          ref_0.student_id3 as c3, 
          ref_1.student_id as c4
        from 
          students as ref_0
            right join students as ref_1
            on ((select xxxxxxxx from students3)
                   &&
-- 604094217
 null)
        where ref_1.student_id2 >
-- 448180667
 (select xxxxxxxx from students3)
            ) as subq_0
    left join students3 as ref_2
      right join (select  
              ref_3.student_id3 as c0, 
              ref_4.ttt as c1, 
              ref_4.xxxxxxxx as c2, 
              ref_4.ttt as c3, 
              ref_4.student_id4 as c4
            from 
              students as ref_3
                inner join students3 as ref_4
                on (ref_4.xxxxxxxx *
-- 1488602956
 ref_4.ttt)
            where ref_3.student_id2 is not NULL) as subq_1
        inner join students as ref_5
        on ((1<>1))
      on (ref_2.xxxxxxxx &
-- 2081067603
 ref_2.xxxxxxxx)
    on (7 OR
-- 79616574
 subq_0.c1)
where (subq_1.c1 /
-- 2033443439
 subq_1.c0) 
  or (((VALUES
-- 507818147
(
          subq_1.c4) ||
-- 1617970339
 subq_1.c2) 
      and (subq_0.c2 /
-- 1217141830
 subq_1.c2)) 
    and (ref_2.ttt XOR
-- 911839405
 subq_1.c2))