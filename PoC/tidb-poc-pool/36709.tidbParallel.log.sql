select  
  ref_1.student_id2 as c0, 
  ref_1.student_id2 as c1
from 
  (select  
          ref_0.student_id as c0, 
          ref_0.student_id2 as c1
        from 
          students as ref_0
        where ref_0.student_id2 &
-- 200600487
 ref_0.student_id2) as subq_0
    right join students as ref_1
    on (ref_1.student_id3 <=
-- 1239485307
 (select ttt from students3)
          )
where (VALUES
-- 218233570
(
      subq_0.c1) MOD
-- 1440727863
 ref_1.student_id2) 
  or ((case when null OR
-- 1305369615
 case when null &&
-- 2005525173
 ref_1.student_id2 then (select ttt from students3)
               else (select ttt from students3)
               end
             then subq_0.c0 else subq_0.c0 end
         <
-- 1425530777
 ref_1.student_id2) 
    and ((ref_1.student_id XOR
-- 991156615
 SPACE
-- 537558022
(
          (select ttt from students3)
            )) 
      and (EXISTS (
        select  
            ref_2.ttt as c0, 
            ref_1.student_id as c1, 
            ref_2.xxxxxxxx as c2, 
            ref_2.xxxxxxxx as c3, 
            ref_2.ttt as c4
          from 
            students3 as ref_2
          where (1=1)))))