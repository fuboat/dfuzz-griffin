select  
  subq_1.c0 as c0, 
  subq_1.c1 as c1, 
  subq_1.c10 as c2, 
  (select xxxxxxxx from students3)
     as c3, 
  subq_1.c8 as c4, 
  subq_1.c1 as c5
from 
  (select  
        subq_0.c1 as c0, 
        subq_0.c2 as c1, 
        subq_0.c0 as c2, 
        ref_0.student_id3 as c3, 
        subq_0.c4 as c4, 
        subq_0.c1 as c5, 
        subq_0.c1 as c6, 
        subq_0.c2 as c7, 
        ref_0.student_id2 as c8, 
        ref_0.student_id2 as c9, 
        subq_0.c0 as c10
      from 
        students as ref_0
          right join (select  
                ref_1.student_id3 as c0, 
                ref_1.student_id2 as c1, 
                ref_1.student_id2 as c2, 
                ref_1.student_id2 as c3, 
                ref_1.student_id3 as c4
              from 
                students as ref_1
              where ref_1.student_id3 OR
-- 1345912263
 null) as subq_0
          on (ref_0.student_id |
-- 1065225195
 subq_0.c2)
      where ref_0.student_id3 is NULL) as subq_1
where null &
-- 216125060
 FIELD
-- 432355860
(
    coalesce(ROUND
-- 1123325975
(
        subq_1.c8,
        (select ttt from students3)
          ),
      case when JSON_VALID
-- 488385901
(
            (select ttt from students3)
              ) AND
-- 1808141220
 VALUES
-- 965618096
(
            subq_1.c0) then subq_1.c9 else subq_1.c9 end
        ),
    null)