select  
  ref_2.student_id as c0, 
  subq_0.c0 as c1, 
  ref_2.student_id2 as c2, 
  ref_2.student_id3 as c3
from 
  (select  
          (select student_id4 from students3)
             as c0
        from 
          students as ref_0
            right join students3 as ref_1
            on (ref_1.xxxxxxxx <
-- 1700684580
 ref_1.xxxxxxxx)
        where ref_1.xxxxxxxx &
-- 224057306
 (select xxxxxxxx from students3)
            ) as subq_0
    left join students as ref_2
    on ((subq_0.c0 is not NULL) 
        and (null &&
-- 362740180
 ref_2.student_id2))
where case when EXISTS (
      select  
          subq_1.c0 as c0
        from 
          (select  
                ref_2.student_id as c0, 
                ref_3.student_id3 as c1, 
                ref_3.student_id2 as c2
              from 
                students as ref_3
              where ((subq_0.c0 is not NULL) 
                  or ((ref_2.student_id %
-- 1926700989
 null) 
                    and ((1=1)))) 
                and (subq_0.c0 OR
-- 1720065891
 null)) as subq_1
        where coalesce(null,
            (select ttt from students3)
              ) >
-- 1170243543
 nullif(null,
            (select ttt from students3)
              )) then case when ref_2.student_id2 is NULL then VALUES
-- 806465268
(
        ref_2.student_id) else VALUES
-- 806465268
(
        ref_2.student_id) end
       else case when ref_2.student_id2 is NULL then VALUES
-- 806465268
(
        ref_2.student_id) else VALUES
-- 806465268
(
        ref_2.student_id) end
       end
     &
-- 224057306
 JSON_ARRAY
-- 2072539626
(
    WEEK
-- 883369330
(
      (select ttt from students3)
        ,
      null),
    (select ttt from students3)
      )