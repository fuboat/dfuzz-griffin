select  
  subq_0.c3 as c0
from 
  (select  
        ref_0.student_id2 as c0, 
        ref_0.student_id as c1, 
        ref_0.student_id as c2, 
        case when EXISTS (
            select  
                ref_2.student_id2 as c0, 
                ref_2.student_id3 as c1, 
                ref_0.student_id as c2, 
                ref_1.student_id4 as c3, 
                ref_0.student_id3 as c4, 
                ref_2.student_id3 as c5, 
                ref_1.student_id4 as c6, 
                ref_0.student_id2 as c7, 
                ref_1.student_id4 as c8, 
                ref_2.student_id3 as c9, 
                ref_0.student_id2 as c10
              from 
                students as ref_2
              where ref_1.xxxxxxxx is NULL) then ref_0.student_id2 else ref_0.student_id2 end
           as c3, 
        ref_0.student_id as c4
      from 
        students as ref_0
          right join students3 as ref_1
          on (3 is NULL)
      where VALUES
-- 1261227241
(
          ref_1.xxxxxxxx) =
-- 1414647625
 ref_0.student_id) as subq_0
where (TIME
-- 56236614
(
      nullif((select ttt from students3)
          ,
        null)) ^
-- 786039021
 JSON_REMOVE
-- 1595930242
(
      case when subq_0.c4 <
-- 722308542
 subq_0.c1 then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
        ,
      case when subq_0.c1 /
-- 1605908235
 (select ttt from students3)
             then (select ttt from students3)
           else (select ttt from students3)
           end
        )) 
  or (ceiling
-- 1200346276
(
      coalesce(case when subq_0.c1 is not NULL then (select ttt from students3)
             else (select ttt from students3)
             end
          ,
        case when null &
-- 939819582
 (select ttt from students3)
               then (select ttt from students3)
             else (select ttt from students3)
             end
          )) |
-- 1338299904
 subq_0.c3)