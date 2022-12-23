select  
  case when ((select xxxxxxxx from students3)
           *
-- 387346491
 case when ref_0.xxxxxxxx !=
-- 1315634022
 ref_0.xxxxxxxx then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
          ) 
      and ((EXISTS (
          select  
              ref_1.xxxxxxxx as c0, 
              ref_1.ttt as c1, 
              ref_1.ttt as c2, 
              ref_0.ttt as c3
            from 
              students3 as ref_1
            where ref_0.student_id4 &
-- 1780695788
 ref_1.ttt)) 
        and (ref_0.student_id4 >
-- 1858721860
 ref_0.xxxxxxxx)) then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
     as c0, 
  ref_0.xxxxxxxx as c1, 
  (select student_id4 from students3)
     as c2, 
  ref_0.xxxxxxxx as c3, 
  ref_0.ttt as c4, 
  FORMAT
-- 523782140
(
    (select ttt from students3)
      ,
    ref_0.ttt) as c5, 
  ref_0.student_id4 as c6, 
  ref_0.ttt as c7
from 
  students3 as ref_0
where EXISTS (
  select  
      ref_3.ttt as c0, 
      99 as c1, 
      subq_0.c4 as c2, 
      subq_0.c1 as c3, 
      subq_0.c0 as c4, 
      ref_3.student_id4 as c5
    from 
      (select  
              ref_2.student_id4 as c0, 
              (select student_id4 from students3)
                 as c1, 
              ref_0.student_id4 as c2, 
              ref_0.xxxxxxxx as c3, 
              (select student_id4 from students3)
                 as c4
            from 
              students3 as ref_2
            where ref_2.ttt >=
-- 1486222842
 ref_0.student_id4) as subq_0
        right join students3 as ref_3
        on (subq_0.c0 = ref_3.student_id4 )
    where subq_0.c1 MOD
-- 1717226057
 VALUES
-- 782630773
(
        subq_0.c0))