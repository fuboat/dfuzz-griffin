select  
  encode
-- 1012354718
(
    concat_ws
-- 1147388315
(
      case when subq_0.c0 >
-- 1858721860
 null then null else null end
        ,
      null),
    CEIL
-- 1172063133
(
      (select student_id4 from students3)
        )) as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2
from 
  (select  
        ref_1.student_id2 as c0
      from 
        students3 as ref_0
          right join students as ref_1
          on (ref_0.student_id4 = ref_1.student_id )
      where COLLATION
-- 1651675551
(
          ref_0.xxxxxxxx) %
-- 412776091
 VALUES
-- 2070199088
(
          ref_0.student_id4)) as subq_0
where (acos
-- 2132764442
(
      (select ttt from students3)
        ) ^
-- 1047372231
 case when (1=1) then subq_0.c0 else subq_0.c0 end
      ) 
  or ((1=1))