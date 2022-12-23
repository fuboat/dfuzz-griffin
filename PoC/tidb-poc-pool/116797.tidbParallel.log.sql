select  
  ref_3.xxxxxxxx as c0, 
  ref_3.ttt as c1, 
  ref_0.xxxxxxxx as c2, 
  ref_3.student_id4 as c3, 
  subq_0.c4 as c4, 
  subq_0.c1 as c5, 
  ref_3.xxxxxxxx as c6, 
  ref_3.student_id4 as c7, 
  ref_0.student_id4 as c8, 
  (select ttt from students3)
     as c9, 
  ref_0.student_id4 as c10, 
  coalesce(ref_3.xxxxxxxx,
    ref_0.xxxxxxxx) as c11, 
  subq_0.c6 as c12, 
  (select student_id2 from students)
     as c13, 
  subq_0.c4 as c14
from 
  students3 as ref_0
      right join (select  
            ref_1.student_id3 as c0, 
            ref_2.xxxxxxxx as c1, 
            ref_1.student_id2 as c2, 
            ref_1.student_id3 as c3, 
            ref_1.student_id3 as c4, 
            ref_2.student_id4 as c5, 
            ref_2.student_id4 as c6, 
            ref_2.ttt as c7
          from 
            students as ref_1
              left join students3 as ref_2
              on (ref_1.student_id is NULL)
          where ((ref_2.ttt OR
-- 1434569908
 ref_2.xxxxxxxx) 
              or (ref_2.ttt OR
-- 1795272062
 ref_2.ttt)) 
            or (ref_1.student_id2 %
-- 1299024120
 ref_2.ttt)) as subq_0
      on (ref_0.xxxxxxxx is NULL)
    right join students3 as ref_3
    on (subq_0.c2 &
-- 1990086512
 subq_0.c7)
where (ref_0.ttt OR
-- 1684062223
 JSON_UNQUOTE
-- 1200450312
(
      case when subq_0.c0 =
-- 1962514488
 subq_0.c6 then subq_0.c1 else subq_0.c1 end
        )) 
  or ((ref_0.xxxxxxxx <
-- 1495560961
 ref_3.ttt) 
    or (MOD
-- 715840749
(
        ref_0.ttt,
        subq_0.c5) &
-- 388876831
 subq_0.c3))