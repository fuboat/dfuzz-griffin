select  
  ref_0.xxxxxxxx as c0, 
  subq_0.c1 as c1, 
  subq_0.c2 as c2, 
  ref_0.ttt as c3, 
  ref_0.xxxxxxxx as c4
from 
  students3 as ref_0
      inner join (select  
            ref_1.xxxxxxxx as c0, 
            ref_1.student_id4 as c1, 
            ref_2.ttt as c2, 
            ref_2.student_id4 as c3, 
            ref_1.student_id4 as c4, 
            ref_2.student_id4 as c5, 
            ref_2.ttt as c6, 
            50 as c7
          from 
            students3 as ref_1
              inner join students3 as ref_2
              on (ref_2.xxxxxxxx is not NULL)
          where (ref_1.student_id4 is NULL) 
            and (ref_1.xxxxxxxx !=
-- 694632511
 (select xxxxxxxx from students3)
                )) as subq_0
      on (subq_0.c6 =
-- 1675873393
 subq_0.c0)
    right join students as ref_3
    on (subq_0.c3 = ref_3.student_id )
where case when null MOD
-- 1380424301
 ref_3.student_id then case when (ref_0.ttt <
-- 838339348
 VALUES
-- 453171629
(
            subq_0.c6)) 
        or (((1=1)) 
          and (subq_0.c4 ||
-- 1877194849
 ref_0.student_id4)) then subq_0.c4 else subq_0.c4 end
       else case when (ref_0.ttt <
-- 838339348
 VALUES
-- 453171629
(
            subq_0.c6)) 
        or (((1=1)) 
          and (subq_0.c4 ||
-- 1877194849
 ref_0.student_id4)) then subq_0.c4 else subq_0.c4 end
       end
     =
-- 2020822518
 ref_0.xxxxxxxx