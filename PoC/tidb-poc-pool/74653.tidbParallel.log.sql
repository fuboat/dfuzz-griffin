select  
  subq_1.c0 as c0, 
  subq_1.c0 as c1, 
  subq_2.c0 as c2, 
  subq_1.c0 as c3, 
  subq_2.c2 as c4, 
  subq_2.c0 as c5, 
  subq_1.c0 as c6, 
  subq_1.c0 as c7, 
  subq_2.c2 as c8
from 
  (select  
          subq_0.c1 as c0
        from 
          (select  
                ref_0.ttt as c0, 
                ref_0.student_id4 as c1, 
                ref_0.xxxxxxxx as c2, 
                ref_0.xxxxxxxx as c3, 
                ref_0.xxxxxxxx as c4, 
                ref_0.student_id4 as c5
              from 
                students3 as ref_0
              where ref_0.xxxxxxxx is not NULL) as subq_0
        where subq_0.c1 |
-- 1544378032
 subq_0.c3) as subq_1
    inner join (select  
          ref_1.student_id as c0, 
          (select student_id3 from students)
             as c1, 
          ref_2.student_id as c2
        from 
          students as ref_1
            right join students as ref_2
            on (null XOR
-- 1215817075
 ref_1.student_id)
        where ref_2.student_id2 XOR
-- 1610060798
 (select xxxxxxxx from students3)
            ) as subq_2
    on (null |
-- 41155977
 subq_2.c2)
where (case when subq_2.c0 *
-- 1867299815
 FROM_UNIXTIME
-- 1415699454
(
          subq_2.c2) then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
       OR
-- 1944378903
 VALUES
-- 799400810
(
      subq_2.c1)) 
  or ((select xxxxxxxx from students3)
       *
-- 667832997
 case when (subq_2.c0 OR
-- 1671196046
 null) 
        or ((subq_1.c0 is NULL) 
          or (null XOR
-- 1215817075
 subq_2.c1)) then case when (select xxxxxxxx from students3)
             XOR
-- 58974267
 (select xxxxxxxx from students3)
             then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         else case when (select xxxxxxxx from students3)
             XOR
-- 58974267
 (select xxxxxxxx from students3)
             then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         end
      )