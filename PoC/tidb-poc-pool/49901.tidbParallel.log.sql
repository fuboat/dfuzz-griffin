select  
  case when subq_0.c2 MOD
-- 1586903190
 subq_0.c3 then subq_0.c3 else subq_0.c3 end
     as c0, 
  JSON_REMOVE
-- 158535326
(
    subq_0.c4,
    subq_0.c1) as c1
from 
  (select  
        ref_0.ttt as c0, 
        ref_1.student_id3 as c1, 
        ref_0.student_id4 as c2, 
        ref_0.ttt as c3, 
        ref_1.student_id as c4, 
        ref_1.student_id as c5, 
        case when ref_1.student_id MOD
-- 1586903190
 ref_0.ttt then ref_0.ttt else ref_0.ttt end
           as c6
      from 
        students3 as ref_0
          right join students as ref_1
          on (ref_1.student_id3 AND
-- 496060028
 ref_0.xxxxxxxx)
      where (1=1)) as subq_0
where subq_0.c6 LIKE
-- 1113502215
 VALUES
-- 425380177
(
    subq_0.c1)