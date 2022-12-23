select  
  ref_0.student_id as c0, 
  ref_1.student_id as c1, 
  ref_1.student_id as c2, 
  ref_1.student_id as c3, 
  ref_1.student_id as c4, 
  ref_1.student_id3 as c5, 
  (select xxxxxxxx from students3)
     as c6, 
  ref_1.student_id as c7
from 
  students as ref_0
    left join students as ref_1
    on (ref_0.student_id ||
-- 87184889
 nullif(case when ref_1.student_id AND
-- 60308425
 null then null else null end
            ,
          (select xxxxxxxx from students3)
            ))
where case when VALUES
-- 944090200
(
        ref_0.student_id) !=
-- 831755997
 ref_1.student_id2 then null else null end
     >
-- 1724694082
 TIMESTAMP
-- 416341786
(
    ADDTIME
-- 672009206
(
      (select ttt from students3)
        ,
      ref_0.student_id3),
    ref_0.student_id)