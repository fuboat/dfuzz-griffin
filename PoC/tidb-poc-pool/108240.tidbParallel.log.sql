select  
  subq_0.c8 as c0, 
  subq_0.c9 as c1, 
  subq_0.c6 as c2, 
  (select ttt from students3)
     as c3
from 
  (select  
        ref_1.student_id2 as c0, 
        (select student_id3 from students)
           as c1, 
        8 as c2, 
        ref_1.student_id as c3, 
        ref_1.student_id2 as c4, 
        ref_0.student_id2 as c5, 
        (select ttt from students3)
           as c6, 
        case when (1=1) then ref_1.student_id2 else ref_1.student_id2 end
           as c7, 
        (select ttt from students3)
           as c8, 
        GREATEST
-- 853894232
(
          case when (1<>1) then (select ttt from students3)
               else (select ttt from students3)
               end
            ,
          ref_1.student_id) as c9
      from 
        students as ref_0
          right join students as ref_1
          on (ref_0.student_id = ref_1.student_id )
      where VALUES
-- 1238386917
(
          ref_1.student_id) OR
-- 1523783727
 ref_0.student_id) as subq_0
where subq_0.c4 LIKE
-- 1821351989
 subq_0.c9