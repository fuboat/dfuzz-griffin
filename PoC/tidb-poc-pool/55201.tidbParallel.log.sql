select  
  subq_0.c3 as c0
from 
  (select  
          ref_0.student_id4 as c0, 
          ref_0.student_id4 as c1, 
          ref_0.student_id4 as c2, 
          41 as c3, 
          ref_0.student_id4 as c4, 
          ref_0.student_id4 as c5
        from 
          students3 as ref_0
        where ref_0.ttt %
-- 1016685695
 ref_0.ttt) as subq_0
    left join (select  
          ref_1.student_id2 as c0, 
          ref_1.student_id3 as c1, 
          ref_1.student_id as c2
        from 
          students as ref_1
        where EXISTS (
          select  
              ref_1.student_id2 as c0
            from 
              students as ref_2
            where (((select ttt from students3)
                     XOR
-- 1533422750
 null) 
                or (24 is NULL)) 
              or (null MOD
-- 1787171368
 null))) as subq_1
    on (case when null MOD
-- 1787171368
 (select ttt from students3)
               then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           *
-- 667832997
 (select ttt from students3)
          )
where coalesce(case when VALUES
-- 1168109159
(
          subq_1.c1) &&
-- 1103762797
 LTRIM
-- 1624074333
(
          (select ttt from students3)
            ) then subq_1.c2 else subq_1.c2 end
      ,
    subq_0.c0) <
-- 2076532804
 null