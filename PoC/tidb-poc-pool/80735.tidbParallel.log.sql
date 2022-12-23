select  
  subq_0.c13 as c0, 
  subq_0.c11 as c1
from 
  (select  
          ref_0.xxxxxxxx as c0, 
          ref_1.ttt as c1, 
          ref_1.ttt as c2, 
          ref_2.ttt as c3, 
          ref_1.ttt as c4, 
          ref_2.ttt as c5, 
          ref_0.student_id4 as c6, 
          ref_2.xxxxxxxx as c7, 
          (select ttt from students3)
             as c8, 
          ref_1.ttt as c9, 
          ref_2.student_id4 as c10, 
          ref_2.student_id4 as c11, 
          case when ref_2.xxxxxxxx !=
-- 559564475
 ref_0.student_id4 then ref_1.ttt else ref_1.ttt end
             as c12, 
          ref_0.xxxxxxxx as c13, 
          ref_2.student_id4 as c14, 
          ref_2.xxxxxxxx as c15, 
          ref_0.student_id4 as c16, 
          ref_2.student_id4 as c17
        from 
          students3 as ref_0
            inner join students3 as ref_1
              right join students3 as ref_2
              on (ref_1.student_id4 = ref_2.student_id4 )
            on (ref_1.xxxxxxxx %
-- 1693250663
 ref_0.xxxxxxxx)
        where ref_1.student_id4 <>
-- 338262215
 ref_2.student_id4) as subq_0
    right join (select  
            90 as c0, 
            ref_3.student_id4 as c1, 
            ref_3.student_id4 as c2, 
            ref_3.student_id4 as c3, 
            ref_3.ttt as c4
          from 
            students3 as ref_3
          where ref_3.ttt >
-- 1885328224
 ref_3.student_id4) as subq_1
      right join students3 as ref_4
      on ((1=1))
    on (subq_0.c17 is NULL)
where subq_0.c1 ^
-- 1132684699
 VALUES
-- 608775474
(
    subq_0.c0)