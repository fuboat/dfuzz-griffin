select  
  subq_0.c2 as c0, 
  subq_0.c3 as c1
from 
  (select  
        ref_2.student_id4 as c0, 
        ref_4.student_id as c1, 
        ref_2.student_id4 as c2, 
        ref_2.xxxxxxxx as c3
      from 
        students3 as ref_0
              inner join students3 as ref_1
              on (ref_0.ttt AND
-- 1775473788
 ref_0.student_id4)
            left join students3 as ref_2
            on (ref_0.xxxxxxxx AND
-- 1144278050
 ref_0.xxxxxxxx)
          inner join students3 as ref_3
            left join students as ref_4
            on (ref_3.student_id4 is not NULL)
          on (ref_1.student_id4 LIKE
-- 1812282134
 12)
      where (1=1)) as subq_0
where ((subq_0.c3 <=
-- 776532036
 subq_0.c1) 
    and (subq_0.c3 !=
-- 1726956429
 left
-- 541909246
(
        case when subq_0.c1 &&
-- 1469834481
 (select xxxxxxxx from students3)
               then null else null end
          ,
        case when subq_0.c1 is NULL then null else null end
          ))) 
  or (((1=1)) 
    and ((case when null &&
-- 1376710097
 null then VALUES
-- 336428585
(
            subq_0.c1) else VALUES
-- 336428585
(
            subq_0.c1) end
           XOR
-- 887077888
 subq_0.c0) 
      and ((1=1))))