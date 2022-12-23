select  
  subq_0.c10 as c0, 
  subq_0.c11 as c1, 
  subq_0.c13 as c2, 
  subq_0.c9 as c3
from 
  (select  
        ref_1.student_id3 as c0, 
        ref_0.xxxxxxxx as c1, 
        ref_0.student_id4 as c2, 
        ref_0.ttt as c3, 
        ref_1.student_id2 as c4, 
        ref_1.student_id as c5, 
        ref_1.student_id2 as c6, 
        ref_1.student_id2 as c7, 
        ref_0.ttt as c8, 
        ref_1.student_id3 as c9, 
        case when (1=1) then ref_1.student_id3 else ref_1.student_id3 end
           as c10, 
        case when ref_1.student_id3 <
-- 614650272
 ref_1.student_id then ref_0.ttt else ref_0.ttt end
           as c11, 
        ref_1.student_id2 as c12, 
        ref_0.student_id4 as c13, 
        ref_1.student_id as c14
      from 
        students3 as ref_0
          right join students as ref_1
          on (ref_0.student_id4 = ref_1.student_id )
      where ref_1.student_id2 ^
-- 998597238
 null) as subq_0
where ((VALUES
-- 1960985290
(
        subq_0.c1) |
-- 2144072703
 subq_0.c2) 
    or (SHA2
-- 2019271173
(
        subq_0.c3,
        subq_0.c7) <=
-- 157840563
 subq_0.c8)) 
  or ((1<>1))