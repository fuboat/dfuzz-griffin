select  
  BENCHMARK
-- 319796227
(
    subq_1.c3,
    subq_1.c14) as c0, 
  subq_1.c10 as c1, 
  nullif(nullif(subq_0.c3,
      subq_1.c15),
    (select ttt from students3)
      ) as c2, 
  case when subq_1.c6 is not NULL then subq_1.c3 else subq_1.c3 end
     as c3
from 
  (select  
          ref_0.student_id3 as c0, 
          ref_1.xxxxxxxx as c1, 
          ref_1.student_id4 as c2, 
          (select ttt from students3)
             as c3, 
          (select student_id3 from students)
             as c4, 
          ref_1.student_id4 as c5, 
          ref_1.xxxxxxxx as c6
        from 
          students as ref_0
            left join students3 as ref_1
            on (ref_1.ttt &
-- 1756996798
 ref_1.xxxxxxxx)
        where ref_0.student_id3 <>
-- 1875036381
 ref_1.student_id4) as subq_0
    right join (select  
          ref_2.xxxxxxxx as c0, 
          case when ((1<>1)) 
              or (ref_3.xxxxxxxx is not NULL) then 43 else 43 end
             as c1, 
          ref_3.xxxxxxxx as c2, 
          ref_2.xxxxxxxx as c3, 
          ref_2.xxxxxxxx as c4, 
          ref_3.xxxxxxxx as c5, 
          ref_3.ttt as c6, 
          ref_3.ttt as c7, 
          ref_2.student_id4 as c8, 
          ref_3.student_id4 as c9, 
          ref_3.ttt as c10, 
          ref_2.student_id4 as c11, 
          ref_3.student_id4 as c12, 
          ref_2.student_id4 as c13, 
          40 as c14, 
          ref_2.ttt as c15, 
          ref_2.xxxxxxxx as c16, 
          ref_2.ttt as c17
        from 
          students3 as ref_2
            inner join students3 as ref_3
            on ((1=1))
        where ref_3.ttt is not NULL) as subq_1
    on (subq_0.c5 MOD
-- 1053479870
 subq_0.c3)
where (subq_0.c2 is not NULL) 
  or (case when subq_0.c3 is not NULL then VALUES
-- 561863538
(
        subq_1.c4) else VALUES
-- 561863538
(
        subq_1.c4) end
       LIKE
-- 2145683577
 subq_1.c0)