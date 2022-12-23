select  
  UUID_TO_BIN
-- 422875567
(
    subq_1.c7,
    subq_1.c8) as c0, 
  subq_1.c4 as c1, 
  subq_1.c2 as c2, 
  subq_1.c4 as c3, 
  case when subq_1.c9 &
-- 1882167440
 subq_1.c7 then subq_1.c9 else subq_1.c9 end
     as c4
from 
  (select  
        ref_1.student_id4 as c0, 
        coalesce(case when ((17 is not NULL) 
                or ((1<>1))) 
              or (((1=1)) 
                and (ref_1.student_id4 AND
-- 693974605
 subq_0.c5)) then ref_1.xxxxxxxx else ref_1.xxxxxxxx end
            ,
          ref_1.xxxxxxxx) as c1, 
        coalesce(subq_0.c1,
          case when (subq_0.c0 |
-- 1518014603
 ref_1.ttt) 
              and (subq_0.c7 ||
-- 1107156497
 subq_0.c2) then ref_1.xxxxxxxx else ref_1.xxxxxxxx end
            ) as c2, 
        ref_1.student_id4 as c3, 
        ref_1.student_id4 as c4, 
        coalesce(subq_0.c5,
          48) as c5, 
        subq_0.c6 as c6, 
        subq_0.c7 as c7, 
        subq_0.c4 as c8, 
        case when ref_1.ttt is not NULL then ref_1.student_id4 else ref_1.student_id4 end
           as c9
      from 
        (select  
                ref_0.student_id4 as c0, 
                ref_0.xxxxxxxx as c1, 
                ref_0.xxxxxxxx as c2, 
                (select student_id3 from students)
                   as c3, 
                ref_0.xxxxxxxx as c4, 
                ref_0.student_id4 as c5, 
                ref_0.student_id4 as c6, 
                ref_0.ttt as c7
              from 
                students3 as ref_0
              where ref_0.xxxxxxxx |
-- 647673978
 ref_0.ttt) as subq_0
          left join students3 as ref_1
          on (subq_0.c1 = ref_1.xxxxxxxx )
      where (select xxxxxxxx from students3)
           <
-- 2082603848
 subq_0.c6) as subq_1
where subq_1.c4 LIKE
-- 1189421943
 VALUES
-- 573392992
(
    subq_1.c8)