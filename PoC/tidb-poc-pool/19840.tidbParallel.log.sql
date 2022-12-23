select  
  ref_0.student_id3 as c0, 
  subq_0.c8 as c1
from 
  students as ref_0
      left join (select  
              ref_1.student_id4 as c0, 
              ref_1.ttt as c1, 
              (select student_id2 from students)
                 as c2, 
              ref_1.ttt as c3, 
              ref_1.student_id4 as c4, 
              ref_1.student_id4 as c5, 
              ref_1.ttt as c6, 
              ref_1.xxxxxxxx as c7, 
              ref_1.student_id4 as c8, 
              ref_1.xxxxxxxx as c9, 
              ref_1.student_id4 as c10, 
              ref_1.xxxxxxxx as c11, 
              ref_1.ttt as c12, 
              ref_1.ttt as c13, 
              ref_1.student_id4 as c14, 
              ref_1.ttt as c15, 
              ref_1.xxxxxxxx as c16, 
              ref_1.ttt as c17
            from 
              students3 as ref_1
            where ((ref_1.student_id4 is NULL) 
                and (ref_1.xxxxxxxx &&
-- 269455306
 ref_1.xxxxxxxx)) 
              and (ref_1.ttt >=
-- 452867621
 ref_1.ttt)) as subq_0
        inner join students3 as ref_2
          inner join students3 as ref_3
            right join students3 as ref_4
            on (ref_3.ttt is NULL)
          on (ref_2.student_id4 &
-- 2053999932
 ref_4.xxxxxxxx)
        on (subq_0.c5 &
-- 2053999932
 ref_3.xxxxxxxx)
      on (ref_3.student_id4 &
-- 491705403
 subq_0.c2)
    right join students as ref_5
    on (ref_0.student_id2 = ref_5.student_id )
where ref_4.xxxxxxxx <>
-- 1237379107
 case when ref_0.student_id3 <>
-- 1472713773
 ref_2.ttt then atan
-- 245382704
(
      VALUES
-- 782630773
(
        ref_3.student_id4),
      subq_0.c11) else atan
-- 245382704
(
      VALUES
-- 782630773
(
        ref_3.student_id4),
      subq_0.c11) end
    