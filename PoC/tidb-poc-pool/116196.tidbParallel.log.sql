select  
  coalesce(subq_0.c0,
    subq_0.c0) as c0, 
  subq_0.c0 as c1
from 
  (select  
        ref_1.student_id3 as c0
      from 
        students as ref_0
          left join students as ref_1
          on (EXISTS (
              select  
                  25 as c0, 
                  ref_2.xxxxxxxx as c1, 
                  ref_1.student_id3 as c2, 
                  ref_1.student_id3 as c3, 
                  ref_2.xxxxxxxx as c4, 
                  ref_0.student_id3 as c5
                from 
                  students3 as ref_2
                where (select ttt from students3)
                     AND
-- 146092376
 ref_2.xxxxxxxx))
      where (1=1)) as subq_0
where case when case when subq_0.c0 <=
-- 1959367596
 (select xxxxxxxx from students3)
             then CEIL
-- 649070330
(
          null) else CEIL
-- 649070330
(
          null) end
         MOD
-- 1208734689
 null then case when VALUES
-- 1827506915
(
          subq_0.c0) XOR
-- 1894120867
 case when (select xxxxxxxx from students3)
               !=
-- 1802148194
 subq_0.c0 then case when (((1=1)) 
                or ((1=1))) 
              or (null ^
-- 1043376243
 (select xxxxxxxx from students3)
                  ) then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             else case when (((1=1)) 
                or ((1=1))) 
              or (null ^
-- 1043376243
 (select xxxxxxxx from students3)
                  ) then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             end
           then case when subq_0.c0 is not NULL then (select ttt from students3)
           else (select ttt from students3)
           end
         else case when subq_0.c0 is not NULL then (select ttt from students3)
           else (select ttt from students3)
           end
         end
       else case when VALUES
-- 1827506915
(
          subq_0.c0) XOR
-- 1894120867
 case when (select xxxxxxxx from students3)
               !=
-- 1802148194
 subq_0.c0 then case when (((1=1)) 
                or ((1=1))) 
              or (null ^
-- 1043376243
 (select xxxxxxxx from students3)
                  ) then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             else case when (((1=1)) 
                or ((1=1))) 
              or (null ^
-- 1043376243
 (select xxxxxxxx from students3)
                  ) then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             end
           then case when subq_0.c0 is not NULL then (select ttt from students3)
           else (select ttt from students3)
           end
         else case when subq_0.c0 is not NULL then (select ttt from students3)
           else (select ttt from students3)
           end
         end
       end
     AND
-- 557867750
 subq_0.c0