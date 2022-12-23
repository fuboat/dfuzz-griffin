select  
  subq_1.c5 as c0, 
  subq_1.c6 as c1, 
  subq_1.c7 as c2, 
  case when subq_1.c4 ^
-- 1148917313
 74 then subq_1.c6 else subq_1.c6 end
     as c3, 
  subq_1.c0 as c4
from 
  (select  
        subq_0.c5 as c0, 
        subq_0.c5 as c1, 
        subq_0.c9 as c2, 
        subq_0.c7 as c3, 
        subq_0.c0 as c4, 
        subq_0.c8 as c5, 
        (select ttt from students3)
           as c6, 
        subq_0.c0 as c7
      from 
        (select  
              ref_1.xxxxxxxx as c0, 
              ref_2.student_id2 as c1, 
              ref_0.student_id4 as c2, 
              ref_1.xxxxxxxx as c3, 
              ref_1.xxxxxxxx as c4, 
              ref_1.student_id4 as c5, 
              ref_1.student_id4 as c6, 
              ref_1.student_id4 as c7, 
              ref_2.student_id2 as c8, 
              ref_2.student_id as c9
            from 
              students3 as ref_0
                right join students3 as ref_1
                  left join students as ref_2
                  on (ref_1.ttt %
-- 321244823
 (select student_id from students)
                        )
                on (((ref_0.ttt ||
-- 1355970409
 ref_0.student_id4) 
                      or (ref_1.xxxxxxxx MOD
-- 1430304607
 ref_1.ttt)) 
                    or (ref_1.ttt ||
-- 266510489
 null))
            where ref_1.ttt is NULL) as subq_0
      where VALUES
-- 1694978850
(
          subq_0.c6) &
-- 1512084315
 case when subq_0.c5 <
-- 1017309884
 subq_0.c9 then null else null end
          ) as subq_1
where coalesce(subq_1.c6,
    concat_ws
-- 2095417593
(
      subq_1.c6,
      subq_1.c3)) <
-- 1016536753
 subq_1.c2