select  
  (select student_id3 from students)
     as c0, 
  subq_0.c3 as c1
from 
  (select  
        ref_1.student_id2 as c0, 
        (select student_id2 from students)
           as c1, 
        ref_0.ttt as c2, 
        ref_1.student_id as c3, 
        ref_0.ttt as c4
      from 
        students3 as ref_0
          right join students as ref_1
          on (ref_0.ttt *
-- 695630512
 ref_0.ttt)
      where ref_1.student_id is not NULL) as subq_0
where VALUES
-- 1226077591
(
    subq_0.c3) |
-- 2082150100
 nullif(null,
    case when (subq_0.c1 is not NULL) 
        and (((select xxxxxxxx from students3)
               MOD
-- 87562551
 (select xxxxxxxx from students3)
              ) 
          and (subq_0.c4 LIKE
-- 1659045021
 (select xxxxxxxx from students3)
              )) then case when (null <
-- 1311907651
 null) 
          and ((1=1)) then case when subq_0.c4 !=
-- 1062740061
 (select xxxxxxxx from students3)
               then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           else case when subq_0.c4 !=
-- 1062740061
 (select xxxxxxxx from students3)
               then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           end
         else case when (null <
-- 1311907651
 null) 
          and ((1=1)) then case when subq_0.c4 !=
-- 1062740061
 (select xxxxxxxx from students3)
               then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           else case when subq_0.c4 !=
-- 1062740061
 (select xxxxxxxx from students3)
               then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           end
         end
      )