select  
  35 as c0, 
  subq_0.c6 as c1, 
  case when (EXISTS (
        select  
            subq_0.c4 as c0, 
            ref_2.student_id as c1, 
            ref_2.student_id as c2, 
            ref_2.student_id3 as c3, 
            subq_0.c6 as c4
          from 
            students as ref_2
          where (select student_id4 from students3)
               is NULL)) 
      or (case when (select ttt from students3)
               ^
-- 28358419
 subq_0.c1 then case when null <>
-- 1858513214
 subq_0.c0 then null else null end
             else case when null <>
-- 1858513214
 subq_0.c0 then null else null end
             end
           AND
-- 2097733858
 subq_0.c2) then subq_0.c6 else subq_0.c6 end
     as c2
from 
  (select  
        ref_1.student_id2 as c0, 
        ref_0.student_id2 as c1, 
        ref_0.student_id3 as c2, 
        ref_0.student_id2 as c3, 
        ref_0.student_id as c4, 
        ref_1.student_id2 as c5, 
        ref_1.student_id as c6
      from 
        students as ref_0
          left join students as ref_1
          on ((select student_id from students)
                 is not NULL)
      where ref_1.student_id2 is NULL) as subq_0
where (DATEDIFF
-- 958031055
(
      VALUES
-- 1659941721
(
        subq_0.c1),
      subq_0.c6) is NULL) 
  and (null !=
-- 1486346804
 case when (subq_0.c3 is NULL) 
        and (subq_0.c5 |
-- 994259781
 null) then case when ((EXISTS (
              select  
                  subq_0.c2 as c0, 
                  ref_3.student_id3 as c1, 
                  ref_3.student_id as c2, 
                  subq_0.c1 as c3, 
                  ref_3.student_id2 as c4, 
                  ref_3.student_id2 as c5, 
                  ref_3.student_id3 as c6, 
                  subq_0.c5 as c7
                from 
                  students as ref_3
                where ref_3.student_id is not NULL)) 
            or ((EXISTS (
                select  
                    ref_4.ttt as c0, 
                    (select student_id from students)
                       as c1, 
                    subq_0.c1 as c2, 
                    subq_0.c0 as c3, 
                    ref_4.xxxxxxxx as c4, 
                    subq_0.c4 as c5, 
                    subq_0.c0 as c6, 
                    subq_0.c2 as c7
                  from 
                    students3 as ref_4
                  where (subq_0.c4 >=
-- 1200716633
 ref_4.xxxxxxxx) 
                    and ((1=1)))) 
              and (subq_0.c5 is NULL))) 
          or (subq_0.c5 OR
-- 315582171
 subq_0.c4) then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         else case when ((EXISTS (
              select  
                  subq_0.c2 as c0, 
                  ref_3.student_id3 as c1, 
                  ref_3.student_id as c2, 
                  subq_0.c1 as c3, 
                  ref_3.student_id2 as c4, 
                  ref_3.student_id2 as c5, 
                  ref_3.student_id3 as c6, 
                  subq_0.c5 as c7
                from 
                  students as ref_3
                where ref_3.student_id is not NULL)) 
            or ((EXISTS (
                select  
                    ref_4.ttt as c0, 
                    (select student_id from students)
                       as c1, 
                    subq_0.c1 as c2, 
                    subq_0.c0 as c3, 
                    ref_4.xxxxxxxx as c4, 
                    subq_0.c4 as c5, 
                    subq_0.c0 as c6, 
                    subq_0.c2 as c7
                  from 
                    students3 as ref_4
                  where (subq_0.c4 >=
-- 1200716633
 ref_4.xxxxxxxx) 
                    and ((1=1)))) 
              and (subq_0.c5 is NULL))) 
          or (subq_0.c5 OR
-- 315582171
 subq_0.c4) then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         end
      )