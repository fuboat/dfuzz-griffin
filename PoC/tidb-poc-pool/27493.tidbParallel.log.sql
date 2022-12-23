select  
  66 as c0, 
  coalesce(subq_0.c3,
    ref_6.student_id) as c1, 
  ref_5.student_id4 as c2, 
  case when subq_0.c3 |
-- 435889744
 ref_0.student_id3 then ref_6.student_id2 else ref_6.student_id2 end
     as c3, 
  ref_3.student_id4 as c4, 
  subq_0.c4 as c5, 
  ref_3.ttt as c6, 
  ref_4.xxxxxxxx as c7
from 
  students as ref_0
        left join students3 as ref_1
        on (ref_1.student_id4 AND
-- 332266748
 ref_1.xxxxxxxx)
      left join (select  
            ref_2.student_id4 as c0, 
            ref_2.ttt as c1, 
            ref_2.student_id4 as c2, 
            ref_2.student_id4 as c3, 
            ref_2.student_id4 as c4, 
            ref_2.xxxxxxxx as c5
          from 
            students3 as ref_2
          where ref_2.student_id4 !=
-- 1350490027
 ref_2.ttt) as subq_0
      on (ref_1.student_id4 = subq_0.c0 )
    inner join students3 as ref_3
        right join students3 as ref_4
          inner join students3 as ref_5
          on (null !=
-- 233665123
 ref_4.student_id4)
        on (((ref_4.ttt %
-- 1656478042
 ref_3.student_id4) 
              or ((ref_3.student_id4 ||
-- 1421186593
 ref_3.ttt) 
                and (ref_4.xxxxxxxx is NULL))) 
            or (ref_5.student_id4 is NULL))
      inner join students as ref_6
      on (ref_4.ttt <>
-- 1662739668
 ref_4.xxxxxxxx)
    on (subq_0.c2 is NULL)
where VALUES
-- 782630773
(
    ref_1.ttt) !=
-- 1967513926
 ref_6.student_id2