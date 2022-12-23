select  
  ref_1.ttt as c0, 
  (select student_id4 from students3)
     as c1, 
  ref_4.student_id4 as c2, 
  ref_0.ttt as c3
from 
  students3 as ref_0
      inner join students3 as ref_1
            inner join students3 as ref_2
            on ((1=1))
          inner join students3 as ref_3
              inner join students3 as ref_4
              on (ref_3.ttt /
-- 596901453
 ref_3.student_id4)
            left join students3 as ref_5
            on (ref_5.student_id4 is NULL)
          on ((ref_4.xxxxxxxx AND
-- 379215053
 ref_3.student_id4) 
              and (ref_3.xxxxxxxx |
-- 1365572144
 ref_5.ttt))
        inner join (select  
              ref_6.student_id2 as c0, 
              ref_6.student_id as c1, 
              ref_6.student_id2 as c2, 
              ref_6.student_id3 as c3, 
              ref_6.student_id as c4
            from 
              students as ref_6
            where (1=1)) as subq_0
        on (ref_2.ttt /
-- 377285294
 ref_1.xxxxxxxx)
      on (subq_0.c1 LIKE
-- 1266377393
 ref_0.ttt)
    right join (select  
          ref_7.xxxxxxxx as c0, 
          ref_7.ttt as c1
        from 
          students3 as ref_7
        where ref_7.student_id4 LIKE
-- 1693914996
 ref_7.student_id4) as subq_1
    on (ref_2.xxxxxxxx ^
-- 1470083730
 subq_1.c1)
where VALUES
-- 166736677
(
    subq_0.c0) ||
-- 1707421716
 ref_2.xxxxxxxx