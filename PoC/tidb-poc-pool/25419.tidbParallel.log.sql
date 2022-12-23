select  
  atan2
-- 311836172
(
    subq_0.c1,
    case when (null |
-- 1726394502
 ref_2.student_id) 
        and (((subq_0.c1 OR
-- 212240185
 subq_0.c1) 
            and (subq_0.c0 LIKE
-- 878903511
 null)) 
          and (EXISTS (
            select  
                ref_2.student_id2 as c0
              from 
                students3 as ref_3
              where ref_2.student_id3 LIKE
-- 1737297171
 subq_0.c0))) then ref_2.student_id3 else ref_2.student_id3 end
      ) as c0, 
  (select student_id4 from students3)
     as c1, 
  subq_0.c1 as c2, 
  case when nullif((select xxxxxxxx from students3)
          ,
        null) AND
-- 1268216175
 ref_2.student_id3 then ref_2.student_id else ref_2.student_id end
     as c3, 
  ref_2.student_id as c4, 
  subq_0.c1 as c5, 
  ref_2.student_id as c6
from 
  (select  
          ref_0.ttt as c0, 
          ref_0.ttt as c1
        from 
          students3 as ref_0
        where EXISTS (
          select  
              ref_0.xxxxxxxx as c0
            from 
              students3 as ref_1
            where ref_1.xxxxxxxx AND
-- 1594115933
 ref_1.ttt)) as subq_0
    left join students as ref_2
    on ((select xxxxxxxx from students3)
           *
-- 1394263038
 null)
where VALUES
-- 631714198
(
    ref_2.student_id) *
-- 1890889683
 ref_2.student_id2