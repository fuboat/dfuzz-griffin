select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2, 
  subq_0.c0 as c3, 
  subq_0.c0 as c4, 
  subq_0.c0 as c5, 
  (select student_id3 from students)
     as c6, 
  (select student_id3 from students)
     as c7, 
  subq_0.c0 as c8, 
  subq_0.c0 as c9, 
  subq_0.c0 as c10, 
  subq_0.c0 as c11, 
  subq_0.c0 as c12, 
  CRC32
-- 1544320159
(
    subq_0.c0) as c13, 
  subq_0.c0 as c14, 
  subq_0.c0 as c15, 
  subq_0.c0 as c16, 
  subq_0.c0 as c17, 
  subq_0.c0 as c18
from 
  (select  
        ref_2.student_id3 as c0
      from 
        students as ref_0
            left join students as ref_1
            on ((1<>1))
          right join students as ref_2
                right join students3 as ref_3
                  inner join students as ref_4
                  on ((1=1))
                on ((1<>1))
              inner join students3 as ref_5
              on (ref_5.xxxxxxxx %
-- 669065093
 ref_5.xxxxxxxx)
            inner join students3 as ref_6
              inner join students3 as ref_7
              on (ref_7.ttt *
-- 914869721
 ref_6.xxxxxxxx)
            on (ref_3.ttt =
-- 2094902511
 ref_2.student_id)
          on (((1<>1)) 
              and ((ref_7.ttt %
-- 1923038562
 ref_3.ttt) 
                and (ref_3.xxxxxxxx ^
-- 736067389
 ref_7.ttt)))
      where ref_3.ttt <
-- 1476931541
 ref_6.ttt) as subq_0
where subq_0.c0 |
-- 530664456
 case when null LIKE
-- 587044853
 COT
-- 1347296982
(
        VALUES
-- 1530620113
(
          subq_0.c0)) then FIND_IN_SET
-- 1355632390
(
      subq_0.c0,
      null) else FIND_IN_SET
-- 1355632390
(
      subq_0.c0,
      null) end
    