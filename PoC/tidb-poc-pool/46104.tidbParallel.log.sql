select  
  case when EXISTS (
      select  
          ref_2.student_id2 as c0, 
          ref_0.ttt as c1, 
          ref_0.student_id4 as c2
        from 
          students as ref_2
        where ref_0.ttt is NULL) then subq_0.c1 else subq_0.c1 end
     as c0
from 
  students3 as ref_0
    right join (select  
          ref_1.student_id as c0, 
          ref_1.student_id2 as c1
        from 
          students as ref_1
        where ref_1.student_id |
-- 1482070158
 ref_1.student_id2) as subq_0
    on (((ref_0.student_id4 is NULL) 
          and (((1<>1)) 
            or (ref_0.ttt is not NULL))) 
        or (((1<>1)) 
          and ((1<>1))))
where ref_0.xxxxxxxx !=
-- 1090087033
 VALUES
-- 1866229215
(
    ref_0.ttt)