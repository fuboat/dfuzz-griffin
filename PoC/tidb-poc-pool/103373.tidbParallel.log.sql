select  
  subq_0.c2 as c0, 
  COALESCE
-- 604947645
(
    NOT
-- 82076773
(
      subq_0.c0),
    case when EXISTS (
        select  
            subq_0.c0 as c0, 
            subq_0.c2 as c1, 
            ref_2.xxxxxxxx as c2, 
            (select xxxxxxxx from students3)
               as c3, 
            ref_2.xxxxxxxx as c4, 
            subq_0.c2 as c5, 
            subq_0.c1 as c6, 
            subq_0.c1 as c7, 
            subq_0.c1 as c8, 
            subq_0.c1 as c9
          from 
            students3 as ref_2
          where EXISTS (
            select  
                ref_2.student_id4 as c0, 
                subq_0.c1 as c1, 
                ref_2.xxxxxxxx as c2, 
                ref_2.student_id4 as c3, 
                subq_0.c0 as c4, 
                ref_3.ttt as c5
              from 
                students3 as ref_3
              where ref_3.ttt =
-- 1469269022
 ref_3.xxxxxxxx)) then null else null end
      ) as c1, 
  subq_0.c1 as c2, 
  subq_0.c1 as c3
from 
  (select  
        ref_0.student_id2 as c0, 
        ref_0.student_id2 as c1, 
        ref_0.student_id as c2
      from 
        students as ref_0
          right join students3 as ref_1
          on (ref_1.ttt /
-- 1780391104
 ref_1.ttt)
      where (1=1)) as subq_0
where case when (subq_0.c1 >
-- 1687332873
 coalesce((select ttt from students3)
            ,
          null)) 
      or (subq_0.c0 AND
-- 641888835
 (select xxxxxxxx from students3)
          ) then case when null /
-- 770477853
 null then case when null ^
-- 1819919772
 null then case when (((1=1)) 
              or (null MOD
-- 652055793
 null)) 
            and ((subq_0.c0 is NULL) 
              or ((select xxxxxxxx from students3)
                   >=
-- 1638341203
 (select ttt from students3)
                  )) then (select ttt from students3)
             else (select ttt from students3)
             end
           else case when (((1=1)) 
              or (null MOD
-- 652055793
 null)) 
            and ((subq_0.c0 is NULL) 
              or ((select xxxxxxxx from students3)
                   >=
-- 1638341203
 (select ttt from students3)
                  )) then (select ttt from students3)
             else (select ttt from students3)
             end
           end
         else case when null ^
-- 1819919772
 null then case when (((1=1)) 
              or (null MOD
-- 652055793
 null)) 
            and ((subq_0.c0 is NULL) 
              or ((select xxxxxxxx from students3)
                   >=
-- 1638341203
 (select ttt from students3)
                  )) then (select ttt from students3)
             else (select ttt from students3)
             end
           else case when (((1=1)) 
              or (null MOD
-- 652055793
 null)) 
            and ((subq_0.c0 is NULL) 
              or ((select xxxxxxxx from students3)
                   >=
-- 1638341203
 (select ttt from students3)
                  )) then (select ttt from students3)
             else (select ttt from students3)
             end
           end
         end
       else case when null /
-- 770477853
 null then case when null ^
-- 1819919772
 null then case when (((1=1)) 
              or (null MOD
-- 652055793
 null)) 
            and ((subq_0.c0 is NULL) 
              or ((select xxxxxxxx from students3)
                   >=
-- 1638341203
 (select ttt from students3)
                  )) then (select ttt from students3)
             else (select ttt from students3)
             end
           else case when (((1=1)) 
              or (null MOD
-- 652055793
 null)) 
            and ((subq_0.c0 is NULL) 
              or ((select xxxxxxxx from students3)
                   >=
-- 1638341203
 (select ttt from students3)
                  )) then (select ttt from students3)
             else (select ttt from students3)
             end
           end
         else case when null ^
-- 1819919772
 null then case when (((1=1)) 
              or (null MOD
-- 652055793
 null)) 
            and ((subq_0.c0 is NULL) 
              or ((select xxxxxxxx from students3)
                   >=
-- 1638341203
 (select ttt from students3)
                  )) then (select ttt from students3)
             else (select ttt from students3)
             end
           else case when (((1=1)) 
              or (null MOD
-- 652055793
 null)) 
            and ((subq_0.c0 is NULL) 
              or ((select xxxxxxxx from students3)
                   >=
-- 1638341203
 (select ttt from students3)
                  )) then (select ttt from students3)
             else (select ttt from students3)
             end
           end
         end
       end
     >=
-- 1571851391
 case when case when (select xxxxxxxx from students3)
             /
-- 880210192
 (select ttt from students3)
             then null else null end
         >
-- 866755776
 VALUES
-- 744409802
(
        subq_0.c2) then coalesce(null,
      (select ttt from students3)
        ) else coalesce(null,
      (select ttt from students3)
        ) end
    