select  
  subq_0.c0 as c0, 
  subq_0.c6 as c1, 
  subq_0.c7 as c2, 
  subq_0.c5 as c3, 
  subq_0.c6 as c4, 
  subq_0.c1 as c5, 
  case when subq_0.c2 >
-- 190770737
 subq_0.c0 then subq_0.c1 else subq_0.c1 end
     as c6, 
  subq_0.c3 as c7, 
  subq_0.c4 as c8, 
  subq_0.c1 as c9, 
  subq_0.c7 as c10, 
  greatest
-- 1426463622
(
    subq_0.c2,
    subq_0.c2) as c11, 
  81 as c12, 
  subq_0.c1 as c13, 
  subq_0.c4 as c14, 
  case when md5
-- 2066557554
(
        subq_0.c2) <>
-- 1028758750
 subq_0.c6 then subq_0.c1 else subq_0.c1 end
     as c15
from 
  (select  
        ref_1.ttt as c0, 
        ref_1.ttt as c1, 
        ref_1.student_id4 as c2, 
        35 as c3, 
        ref_1.student_id4 as c4, 
        ref_0.student_id as c5, 
        ref_0.student_id as c6, 
        (select student_id3 from students)
           as c7
      from 
        students as ref_0
          right join students3 as ref_1
          on (ref_0.student_id3 = ref_1.student_id4 )
      where ref_1.ttt is NULL) as subq_0
where (((subq_0.c1 &
-- 651801181
 subq_0.c1) 
      or (case when subq_0.c0 is not NULL then case when (select student_id4 from students3)
                 *
-- 754300597
 (select student_id4 from students3)
                 then null else null end
             else case when (select student_id4 from students3)
                 *
-- 754300597
 (select student_id4 from students3)
                 then null else null end
             end
           XOR
-- 1116194002
 subq_0.c1)) 
    or (subq_0.c1 MOD
-- 483911450
 subq_0.c3)) 
  and (VALUES
-- 1734566766
(
      subq_0.c0) <>
-- 1028758750
 subq_0.c5)