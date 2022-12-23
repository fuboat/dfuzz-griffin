select  
  case when (1<>1) then subq_1.c1 else subq_1.c1 end
     as c0
from 
  students as ref_0
    left join (select  
              ref_3.ttt as c0, 
              ref_1.student_id as c1, 
              ref_2.student_id4 as c2, 
              ref_3.ttt as c3, 
              ref_3.student_id4 as c4, 
              ref_2.student_id4 as c5, 
              ref_2.student_id4 as c6, 
              ref_1.student_id2 as c7
            from 
              students as ref_1
                left join students3 as ref_2
                  inner join students3 as ref_3
                  on ((1=1))
                on (ref_3.ttt is not NULL)
            where ref_3.ttt is not NULL) as subq_0
        right join (select  
              ref_4.student_id3 as c0, 
              ref_4.student_id as c1, 
              ref_4.student_id as c2, 
              ref_4.student_id2 as c3, 
              ref_4.student_id2 as c4, 
              ref_4.student_id2 as c5
            from 
              students as ref_4
            where ((1<>1)) 
              or (ref_4.student_id2 >
-- 1028758750
 (select xxxxxxxx from students3)
                  )) as subq_1
        on (subq_1.c2 is NULL)
      left join students as ref_5
      on (subq_1.c4 %
-- 2114060442
 subq_0.c2)
    on (subq_0.c7 is NULL)
where (subq_0.c0 <>
-- 285884625
 subq_0.c3) 
  or (case when (subq_1.c4 is NULL) 
        and (null &&
-- 116105230
 case when null &
-- 360140678
 (select xxxxxxxx from students3)
                 then null else null end
            ) then VALUES
-- 616236492
(
        subq_0.c3) else VALUES
-- 616236492
(
        subq_0.c3) end
       &&
-- 290283398
 BENCHMARK
-- 1085041389
(
      subq_0.c0,
      subq_0.c0))