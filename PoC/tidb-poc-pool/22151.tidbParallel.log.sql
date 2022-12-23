select  
  nullif(subq_0.c0,
    ref_2.xxxxxxxx) as c0, 
  ref_4.student_id as c1, 
  nullif(subq_0.c3,
    ref_3.student_id3) as c2
from 
  (select  
          ref_0.xxxxxxxx as c0, 
          ref_1.student_id as c1, 
          ref_0.ttt as c2, 
          ref_0.student_id4 as c3
        from 
          students3 as ref_0
            left join students as ref_1
            on ((ref_1.student_id2 is not NULL) 
                or ((1<>1)))
        where ref_1.student_id is NULL) as subq_0
    inner join students3 as ref_2
      left join students as ref_3
        inner join students as ref_4
        on (56 XOR
-- 653338564
 null)
      on (ref_2.ttt LIKE
-- 446967900
 ref_3.student_id2)
    on ((subq_0.c3 =
-- 404319061
 ref_2.xxxxxxxx) 
        or (subq_0.c2 !=
-- 419922409
 subq_0.c2))
where subq_0.c0 %
-- 493058624
 case when subq_0.c2 AND
-- 512731902
 VALUES
-- 1555368808
(
        ref_3.student_id2) then ref_2.student_id4 else ref_2.student_id4 end
    