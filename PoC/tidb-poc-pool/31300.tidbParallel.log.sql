select  
  ref_1.student_id3 as c0, 
  ref_1.student_id2 as c1
from 
  (select  
          ref_0.xxxxxxxx as c0, 
          ref_0.student_id4 as c1, 
          case when ref_0.ttt /
-- 914576914
 ref_0.xxxxxxxx then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             as c2
        from 
          students3 as ref_0
        where (select student_id from students)
             OR
-- 1443908254
 ref_0.xxxxxxxx) as subq_0
    left join students as ref_1
    on ((1=1))
where TRUNCATE
-- 1115218657
(
    subq_0.c2,
    coalesce(null,
      (select ttt from students3)
        )) ||
-- 1755471652
 nullif(coalesce(VALUES
-- 744409802
(
        subq_0.c2),
      LENGTH
-- 2092525963
(
        ref_1.student_id2)),
    BINARY
-- 493609498
(
      subq_0.c0))