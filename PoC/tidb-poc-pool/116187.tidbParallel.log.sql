select  
  subq_0.c0 as c0, 
  subq_0.c2 as c1, 
  subq_0.c2 as c2, 
  case when MAKE_SET
-- 793447534
(
        subq_0.c0,
        null) XOR
-- 1377160374
 FROM_UNIXTIME
-- 1343577948
(
        subq_0.c0) then nullif(subq_0.c2,
      subq_0.c2) else nullif(subq_0.c2,
      subq_0.c2) end
     as c3, 
  subq_0.c1 as c4, 
  subq_0.c1 as c5, 
  (select student_id from students)
     as c6, 
  subq_0.c0 as c7, 
  subq_0.c2 as c8, 
  subq_0.c0 as c9, 
  subq_0.c1 as c10, 
  subq_0.c0 as c11, 
  subq_0.c2 as c12, 
  subq_0.c0 as c13, 
  DAYOFWEEK
-- 1928295252
(
    subq_0.c0) as c14, 
  (select xxxxxxxx from students3)
     as c15, 
  REVERSE
-- 1324811796
(
    subq_0.c2) as c16, 
  subq_0.c2 as c17, 
  subq_0.c1 as c18
from 
  (select  
        ref_3.xxxxxxxx as c0, 
        ref_2.student_id4 as c1, 
        ref_3.student_id4 as c2
      from 
        students as ref_0
            right join students3 as ref_1
            on (ref_0.student_id is not NULL)
          inner join students3 as ref_2
            left join students3 as ref_3
            on ((1<>1))
          on ((select xxxxxxxx from students3)
                 !=
-- 1180889079
 ref_2.xxxxxxxx)
      where ref_1.ttt %
-- 990784207
 VALUES
-- 2031227338
(
          ref_3.xxxxxxxx)) as subq_0
where subq_0.c0 AND
-- 1688156489
 subq_0.c1