select  
  case when EXISTS (
      select  
          subq_2.c0 as c0, 
          subq_0.c0 as c1, 
          subq_2.c0 as c2, 
          subq_0.c0 as c3, 
          ref_4.student_id as c4, 
          ref_4.student_id3 as c5, 
          subq_2.c0 as c6, 
          subq_0.c0 as c7, 
          (select xxxxxxxx from students3)
             as c8
        from 
          students as ref_4
        where (1<>1)) then subq_2.c0 else subq_2.c0 end
     as c0, 
  subq_0.c0 as c1, 
  subq_2.c0 as c2, 
  LOAD_FILE
-- 1210006058
(
    null) as c3, 
  subq_2.c0 as c4
from 
  (select  
          (select student_id from students)
             as c0
        from 
          students as ref_0
              inner join students3 as ref_1
              on (ref_1.ttt |
-- 837072444
 ref_1.ttt)
            right join students as ref_2
            on (ref_2.student_id2 |
-- 1940451370
 ref_0.student_id3)
        where ref_1.xxxxxxxx OR
-- 610090555
 null) as subq_0
    right join (select  
          subq_1.c2 as c0
        from 
          (select  
                ref_3.student_id3 as c0, 
                ref_3.student_id2 as c1, 
                ref_3.student_id as c2, 
                ref_3.student_id as c3, 
                ref_3.student_id as c4
              from 
                students as ref_3
              where ref_3.student_id2 =
-- 338993126
 (select ttt from students3)
                  ) as subq_1
        where subq_1.c0 AND
-- 447133447
 subq_1.c4) as subq_2
    on ((select ttt from students3)
           AND
-- 1714061190
 subq_0.c0)
where case when subq_0.c0 is not NULL then VALUES
-- 313093321
(
      subq_0.c0) else VALUES
-- 313093321
(
      subq_0.c0) end
     <=
-- 1993184210
 nullif(nullif((select ttt from students3)
        ,
      (select ttt from students3)
        ),
    (select ttt from students3)
      )