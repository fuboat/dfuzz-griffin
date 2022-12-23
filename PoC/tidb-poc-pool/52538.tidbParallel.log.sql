select  
  subq_0.c4 as c0, 
  subq_0.c6 as c1
from 
  (select  
        coalesce(ref_0.ttt,
          ref_0.ttt) as c0, 
        ref_0.student_id4 as c1, 
        ref_0.ttt as c2, 
        VALUES
-- 234369956
(
          ref_0.xxxxxxxx) as c3, 
        ref_0.ttt as c4, 
        ref_1.student_id3 as c5, 
        ref_1.student_id2 as c6
      from 
        students3 as ref_0
          left join students as ref_1
          on (ref_1.student_id2 is not NULL)
      where (((1<>1)) 
          and (((ref_0.xxxxxxxx <
-- 1486597204
 ref_1.student_id2) 
              or (ref_0.ttt %
-- 327350406
 ref_1.student_id2)) 
            and ((ref_1.student_id2 <=
-- 1959405922
 ref_1.student_id2) 
              or (((1=1)) 
                and (ref_0.student_id4 MOD
-- 69892657
 ref_0.xxxxxxxx))))) 
        or ((EXISTS (
            select  
                ref_1.student_id as c0, 
                ref_2.student_id as c1, 
                ref_1.student_id2 as c2
              from 
                students as ref_2
              where ((1<>1)) 
                or (ref_1.student_id is not NULL))) 
          or (ref_0.ttt is NULL))) as subq_0
where ((subq_0.c3 >
-- 396387899
 subq_0.c5) 
    or (STR_TO_DATE
-- 2018039385
(
        case when subq_0.c4 *
-- 1921771653
 subq_0.c0 then null else null end
          ,
        subq_0.c0) |
-- 1214828337
 subq_0.c3)) 
  or (subq_0.c6 is NULL)