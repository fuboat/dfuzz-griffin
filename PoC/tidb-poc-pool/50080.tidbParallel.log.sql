select  
  subq_0.c0 as c0, 
  subq_0.c1 as c1, 
  86 as c2
from 
  (select  
        ref_1.student_id3 as c0, 
        ref_1.student_id as c1, 
        ref_0.student_id2 as c2
      from 
        students as ref_0
          right join students as ref_1
            left join students as ref_2
            on (null <=
-- 1431419379
 ref_1.student_id)
          on ((1=1))
      where (select ttt from students3)
           MOD
-- 2416949
 ref_1.student_id) as subq_0
where (subq_0.c2 is NULL) 
  or (case when (1<>1) then case when ((null <
-- 933110197
 null) 
            and (((select xxxxxxxx from students3)
                   <=
-- 707900973
 (select xxxxxxxx from students3)
                  ) 
              or ((select xxxxxxxx from students3)
                   >
-- 964445884
 (select xxxxxxxx from students3)
                  ))) 
          and (((select xxxxxxxx from students3)
                 &
-- 943947739
 (select ttt from students3)
                ) 
            and ((select ttt from students3)
                 /
-- 771151432
 subq_0.c1)) then VALUES
-- 540380270
(
          subq_0.c1) else VALUES
-- 540380270
(
          subq_0.c1) end
         else case when ((null <
-- 933110197
 null) 
            and (((select xxxxxxxx from students3)
                   <=
-- 707900973
 (select xxxxxxxx from students3)
                  ) 
              or ((select xxxxxxxx from students3)
                   >
-- 964445884
 (select xxxxxxxx from students3)
                  ))) 
          and (((select xxxxxxxx from students3)
                 &
-- 943947739
 (select ttt from students3)
                ) 
            and ((select ttt from students3)
                 /
-- 771151432
 subq_0.c1)) then VALUES
-- 540380270
(
          subq_0.c1) else VALUES
-- 540380270
(
          subq_0.c1) end
         end
       <
-- 933110197
 null)