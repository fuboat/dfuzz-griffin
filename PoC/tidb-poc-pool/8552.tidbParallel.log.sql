select  
  subq_0.c2 as c0
from 
  (select  
          (select student_id3 from students)
             as c0, 
          ref_0.student_id4 as c1, 
          ref_0.xxxxxxxx as c2
        from 
          students3 as ref_0
        where ref_0.ttt &
-- 1920083750
 ref_0.ttt) as subq_0
    left join students as ref_1
    on (ref_1.student_id is NULL)
where ((VALUES
-- 1023720679
(
        subq_0.c2) LIKE
-- 1435014241
 nullif(ref_1.student_id3,
        (select student_id from students)
          )) 
    or ((1<>1))) 
  and (case when subq_0.c2 OR
-- 1209464730
 subq_0.c2 then (select ttt from students3)
         else (select ttt from students3)
         end
       OR
-- 932163249
 FROM_UNIXTIME
-- 1415699454
(
      (select ttt from students3)
        ,
      subq_0.c2))