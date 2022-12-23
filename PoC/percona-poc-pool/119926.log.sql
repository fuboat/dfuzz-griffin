select  
  subq_1.c10 as c0
from 
  (select  
        ref_1.xxxxxxxx as c0, 
        ref_1.xxxxxxxx as c1, 
        ref_1.ttt as c2, 
        case when EXISTS (
            select  
                subq_0.c0 as c0, 
                subq_0.c0 as c1
              from 
                students as ref_2
              where (select xxxxxxxx from students3)
                   MOD
-- 1410289926
 ref_2.student_id) then 9 else 9 end
           as c3, 
        subq_0.c0 as c4, 
        (select xxxxxxxx from students3)
           as c5, 
        subq_0.c0 as c6, 
        93 as c7, 
        subq_0.c0 as c8, 
        (select xxxxxxxx from students3)
           as c9, 
        ref_1.student_id4 as c10
      from 
        (select  
                (select student_id2 from students)
                   as c0, 
                ref_0.student_id as c1
              from 
                students as ref_0
              where null %
-- 1086031692
 (select xxxxxxxx from students3)
                  ) as subq_0
          inner join students3 as ref_1
          on (((ref_1.student_id4 OR
-- 1005427491
 ref_1.xxxxxxxx) 
                or (ref_1.ttt ||
-- 1854971098
 ref_1.xxxxxxxx)) 
              or (ref_1.ttt *
-- 214116548
 ref_1.xxxxxxxx))
      where (1=1)) as subq_1
where subq_1.c8 &
-- 486731787
 case when subq_1.c9 is NULL then subq_1.c5 else subq_1.c5 end
    