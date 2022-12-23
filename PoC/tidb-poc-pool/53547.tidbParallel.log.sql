select  
  subq_2.c2 as c0, 
  subq_0.c1 as c1, 
  subq_2.c5 as c2, 
  (select xxxxxxxx from students3)
     as c3, 
  subq_1.c4 as c4, 
  subq_2.c0 as c5
from 
  (select  
          ref_0.xxxxxxxx as c0, 
          ref_0.student_id4 as c1, 
          ref_1.xxxxxxxx as c2, 
          99 as c3, 
          ref_0.ttt as c4, 
          ref_1.xxxxxxxx as c5, 
          ref_1.student_id4 as c6, 
          ref_0.xxxxxxxx as c7, 
          100 as c8, 
          ref_1.xxxxxxxx as c9, 
          ref_1.xxxxxxxx as c10
        from 
          students3 as ref_0
            inner join students3 as ref_1
            on (ref_0.xxxxxxxx *
-- 387346491
 ref_1.xxxxxxxx)
        where (select student_id4 from students3)
             <=
-- 559412924
 (select student_id4 from students3)
            ) as subq_0
    inner join (select  
              ref_2.student_id4 as c0, 
              ref_2.ttt as c1, 
              ref_2.ttt as c2, 
              ref_2.xxxxxxxx as c3, 
              ref_2.xxxxxxxx as c4, 
              ref_2.ttt as c5
            from 
              students3 as ref_2
            where ref_2.xxxxxxxx &&
-- 160051528
 ref_2.xxxxxxxx) as subq_1
        inner join students3 as ref_3
        on (subq_1.c2 = ref_3.ttt )
      right join (select  
            ref_5.student_id4 as c0, 
            ref_5.ttt as c1, 
            ref_5.ttt as c2, 
            ref_5.student_id4 as c3, 
            ref_5.student_id4 as c4, 
            ref_4.student_id as c5, 
            ref_5.student_id4 as c6, 
            ref_5.xxxxxxxx as c7, 
            ref_4.student_id as c8, 
            ref_5.ttt as c9
          from 
            students as ref_4
              inner join students3 as ref_5
              on ((1=1))
          where ref_5.ttt <=
-- 1447267605
 ref_5.ttt) as subq_2
      on (ref_3.xxxxxxxx = subq_2.c7 )
    on (subq_2.c8 <>
-- 1704365084
 (select ttt from students3)
          )
where VALUES
-- 146266066
(
    subq_1.c1) ||
-- 1738110294
 ref_3.ttt