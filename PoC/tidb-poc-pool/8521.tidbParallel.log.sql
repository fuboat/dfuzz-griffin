select  
  subq_0.c0 as c0, 
  subq_0.c1 as c1, 
  (select student_id4 from students3)
     as c2, 
  case when null |
-- 262692685
 subq_0.c0 then subq_0.c1 else subq_0.c1 end
     as c3, 
  subq_0.c1 as c4
from 
  (select  
        ref_1.xxxxxxxx as c0, 
        ref_0.student_id3 as c1
      from 
        students as ref_0
          inner join students3 as ref_1
              right join students as ref_2
                left join students3 as ref_3
                on (ref_2.student_id = ref_3.student_id4 )
              on (ref_3.student_id4 is NULL)
            right join students3 as ref_4
            on (ref_1.xxxxxxxx LIKE
-- 1543755629
 ref_4.ttt)
          on ((ref_1.xxxxxxxx |
-- 262692685
 ref_4.xxxxxxxx) 
              or (ref_3.ttt /
-- 1960709859
 ref_4.xxxxxxxx))
      where ref_3.ttt is not NULL) as subq_0
where VALUES
-- 1449508341
(
    subq_0.c1) <=
-- 1346811305
 subq_0.c1