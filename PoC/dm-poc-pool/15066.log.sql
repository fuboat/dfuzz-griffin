select  
  ExtractValue
-- 1255179497
(
    cast(REGEXP_INSTR
-- 774044599
(
      cast(subq_0.c0 as INT),
      cast(REGEXP_SUBSTR
-- 1197352298
(
        cast((select xxxxxxxx from students3)
           as TEXT),
        cast(subq_0.c0 as INT)) as TEXT)) as INT),
    cast(cast(null as TEXT) as TEXT)) as c0, 
  subq_0.c0 as c1, 
  case when subq_0.c0 is NULL then (select student_id from students)
       else (select student_id from students)
       end
     as c2, 
  CONCAT
-- 1374344043
(
    cast((select xxxxxxxx from students3)
       as TEXT),
    cast(subq_0.c0 as INT)) as c3
from 
  (select  
        ref_4.student_id4 as c0
      from 
        students3 as ref_0
          right join students as ref_1
              inner join students as ref_2
              on (ref_1.student_id LIKE
-- 783368690
 ref_2.student_id2)
            inner join students as ref_3
              inner join students3 as ref_4
              on (ref_3.student_id2 = ref_4.student_id4 )
            on (ref_1.student_id = ref_4.student_id4 )
          on (ref_0.student_id4 = ref_1.student_id )
      where (1=1)) as subq_0
where subq_0.c0 ==
-- 1189641421
 subq_0.c0