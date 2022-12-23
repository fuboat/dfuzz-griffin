select  
  ref_1.student_id3 as c0, 
  ref_0.student_id3 as c1
from 
  students as ref_0
    left join students as ref_1
    on (ref_0.student_id2 = ref_1.student_id )
where (select ttt from students3)
     LIKE
-- 1208734689
 case when POW
-- 1473271908
(
        ref_0.student_id2,
        ref_1.student_id) ||
-- 488059543
 null then VALUES
-- 1746943939
(
      ref_1.student_id3) else VALUES
-- 1746943939
(
      ref_1.student_id3) end
    