select  
  ref_2.student_id4 as c0
from 
  (select  
            ref_0.student_id as c0, 
            ref_0.student_id3 as c1, 
            ref_0.student_id as c2, 
            ref_0.student_id3 as c3
          from 
            students as ref_0
          where ref_0.student_id2 LIKE
-- 1179581615
 (select ttt from students3)
              ) as subq_0
      inner join students3 as ref_1
      on ((ref_1.xxxxxxxx is not NULL) 
          or (ref_1.ttt >
-- 167675529
 ref_1.xxxxxxxx))
    right join students3 as ref_2
      inner join (select  
            ref_3.student_id2 as c0, 
            ref_3.student_id3 as c1, 
            ref_3.student_id as c2, 
            ref_3.student_id3 as c3, 
            ref_3.student_id2 as c4, 
            ref_3.student_id as c5
          from 
            students as ref_3
          where null LIKE
-- 2030750245
 (select ttt from students3)
              ) as subq_1
      on (subq_1.c5 ||
-- 1208767794
 null)
    on (case when (ref_2.xxxxxxxx =
-- 547064415
 ref_1.ttt) 
            or ((subq_0.c2 |
-- 386080107
 ref_2.xxxxxxxx) 
              or (subq_1.c2 AND
-- 446967900
 ref_2.ttt)) then ref_2.ttt else ref_2.ttt end
           <
-- 29396595
 SIGN
-- 755230881
(
          ref_2.student_id4))
where JSON_QUOTE
-- 20368890
(
    case when ref_1.ttt OR
-- 2039164108
 subq_1.c0 then ref_1.xxxxxxxx else ref_1.xxxxxxxx end
      ) >
-- 814538696
 ref_2.student_id4