select  
  ref_1.student_id as c0, 
  ref_1.student_id2 as c1, 
  subq_0.c0 as c2, 
  ref_1.student_id as c3, 
  subq_0.c0 as c4, 
  subq_0.c0 as c5, 
  subq_0.c0 as c6, 
  subq_0.c0 as c7
from 
  (select  
          ref_0.student_id4 as c0
        from 
          students3 as ref_0
        where ref_0.student_id4 is not NULL) as subq_0
    right join students as ref_1
    on (subq_0.c0 = ref_1.student_id )
where nullif(nullif(VALUES
-- 782630773
(
        subq_0.c0),
      case when (1<>1) then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
        ),
    (select xxxxxxxx from students3)
      ) OR
-- 1051858969
 case when (ref_1.student_id2 LIKE
-- 860516127
 subq_0.c0) 
      and (case when (1<>1) then (select ttt from students3)
             else (select ttt from students3)
             end
           =
-- 1799878206
 subq_0.c0) then case when subq_0.c0 is not NULL then (select ttt from students3)
         else (select ttt from students3)
         end
       else case when subq_0.c0 is not NULL then (select ttt from students3)
         else (select ttt from students3)
         end
       end
    