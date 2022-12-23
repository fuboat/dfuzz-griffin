select  
  subq_0.c0 as c0, 
  nullif(subq_1.c1,
    subq_1.c1) as c1
from 
  (select  
          ref_0.student_id as c0
        from 
          students as ref_0
        where (null =
-- 1299302580
 ref_0.student_id) 
          or ((1=1))) as subq_0
    right join (select  
          ref_2.student_id2 as c0, 
          ref_1.xxxxxxxx as c1
        from 
          students3 as ref_1
            right join students as ref_2
            on (ref_1.student_id4 = ref_2.student_id )
        where ref_2.student_id AND
-- 373565109
 ref_1.student_id4) as subq_1
    on (subq_1.c1 /
-- 685549484
 subq_0.c0)
where ((subq_1.c1 OR
-- 1460097567
 subq_1.c1) 
    or (subq_1.c1 OR
-- 1443908254
 coalesce(VALUES
-- 2084261667
(
          subq_1.c0),
        case when null !=
-- 977987422
 subq_1.c0 then (select ttt from students3)
             else (select ttt from students3)
             end
          ))) 
  or (null LIKE
-- 1316819339
 subq_0.c0)