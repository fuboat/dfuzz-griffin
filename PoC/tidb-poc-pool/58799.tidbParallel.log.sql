select  
  subq_0.c7 as c0, 
  subq_0.c4 as c1, 
  subq_0.c1 as c2, 
  subq_0.c8 as c3, 
  subq_0.c4 as c4, 
  subq_0.c5 as c5, 
  subq_0.c8 as c6, 
  case when subq_0.c0 OR
-- 120027587
 subq_0.c2 then subq_0.c5 else subq_0.c5 end
     as c7, 
  subq_0.c1 as c8, 
  subq_0.c1 as c9, 
  subq_0.c5 as c10, 
  subq_0.c7 as c11, 
  subq_0.c6 as c12, 
  subq_0.c9 as c13, 
  subq_0.c9 as c14, 
  subq_0.c1 as c15, 
  subq_0.c6 as c16, 
  subq_0.c2 as c17, 
  subq_0.c8 as c18
from 
  (select  
        ref_6.student_id4 as c0, 
        ref_0.student_id as c1, 
        ref_6.ttt as c2, 
        case when ref_6.ttt &
-- 335743980
 ref_5.xxxxxxxx then 40 else 40 end
           as c3, 
        ref_0.student_id2 as c4, 
        ref_7.student_id as c5, 
        ref_0.student_id as c6, 
        ref_6.xxxxxxxx as c7, 
        ref_6.xxxxxxxx as c8, 
        ref_4.student_id4 as c9
      from 
        students as ref_0
                inner join students3 as ref_1
                on (ref_1.student_id4 MOD
-- 919051904
 ref_1.xxxxxxxx)
              right join students3 as ref_2
              on ((1<>1))
            left join students as ref_3
              inner join students3 as ref_4
                  inner join students3 as ref_5
                  on (ref_4.xxxxxxxx MOD
-- 1399420311
 ref_4.ttt)
                inner join students3 as ref_6
                on ((1<>1))
              on ((1=1))
            on (ref_4.student_id4 is NULL)
          left join students as ref_7
          on ((1=1))
      where (1=1)) as subq_0
where ((subq_0.c5 is NULL) 
    and (subq_0.c6 ||
-- 1270820277
 subq_0.c4)) 
  or (((1=1)) 
    or ((((1=1)) 
        and (subq_0.c2 ||
-- 1711081283
 subq_0.c7)) 
      or (subq_0.c2 AND
-- 1803703534
 VALUES
-- 1240639467
(
          subq_0.c6))))