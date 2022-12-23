select  
  ref_4.student_id as c0, 
  ref_4.student_id2 as c1, 
  subq_0.c2 as c2, 
  ref_3.student_id4 as c3, 
  ref_3.student_id4 as c4, 
  case when case when ref_3.student_id4 %
-- 412776091
 ref_3.student_id4 then subq_0.c2 else subq_0.c2 end
         /
-- 653468858
 ref_3.xxxxxxxx then ref_2.student_id4 else ref_2.student_id4 end
     as c5, 
  (select student_id from students)
     as c6, 
  subq_0.c2 as c7, 
  ref_4.student_id3 as c8, 
  ref_3.xxxxxxxx as c9, 
  subq_0.c0 as c10, 
  58 as c11, 
  coalesce(21,
    subq_0.c1) as c12, 
  ref_4.student_id as c13, 
  coalesce(subq_0.c2,
    ref_2.ttt) as c14, 
  ref_3.student_id4 as c15, 
  19 as c16
from 
  (select  
          WEEK
-- 1716727459
(
            ref_1.ttt,
            ref_0.xxxxxxxx) as c0, 
          ref_0.student_id4 as c1, 
          ref_0.ttt as c2
        from 
          students3 as ref_0
            left join students3 as ref_1
            on ((1=1))
        where ref_1.ttt ^
-- 427355115
 ref_0.xxxxxxxx) as subq_0
    left join students3 as ref_2
        inner join students3 as ref_3
        on (ref_3.ttt |
-- 1985433483
 ref_2.xxxxxxxx)
      right join students as ref_4
      on ((1=1))
    on (subq_0.c1 = ref_4.student_id )
where subq_0.c2 !=
-- 1804289383
 case when (select student_id4 from students3)
         is NULL then nullif(VALUES
-- 1778818446
(
        ref_4.student_id2),
      subq_0.c0) else nullif(VALUES
-- 1778818446
(
        ref_4.student_id2),
      subq_0.c0) end
    