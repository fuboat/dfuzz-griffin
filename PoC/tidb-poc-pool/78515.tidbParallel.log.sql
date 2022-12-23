select  
  MAKE_SET
-- 93232173
(
    subq_1.c0,
    subq_1.c4) as c0, 
  subq_0.c0 as c1
from 
  (select  
          case when ref_0.student_id MOD
-- 2016764524
 ref_1.xxxxxxxx then ref_1.xxxxxxxx else ref_1.xxxxxxxx end
             as c0
        from 
          students as ref_0
            inner join students3 as ref_1
            on (ref_0.student_id3 ^
-- 1388391521
 ref_1.student_id4)
        where (1=1)) as subq_0
    left join (select  
          ref_2.xxxxxxxx as c0, 
          ref_2.student_id4 as c1, 
          ref_2.ttt as c2, 
          (select student_id4 from students3)
             as c3, 
          ref_2.student_id4 as c4, 
          ref_2.student_id4 as c5
        from 
          students3 as ref_2
        where ref_2.ttt !=
-- 1804289383
 ref_2.ttt) as subq_1
    on (subq_0.c0 = subq_1.c0 )
where VALUES
-- 335635625
(
    subq_0.c0) !=
-- 1804289383
 subq_1.c2