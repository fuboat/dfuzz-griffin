select  
  subq_0.c1 as c0, 
  (select xxxxxxxx from students3)
     as c1, 
  subq_0.c1 as c2, 
  54 as c3
from 
  (select  
        ref_2.student_id2 as c0, 
        case when (1=1) then ref_6.student_id3 else ref_6.student_id3 end
           as c1, 
        ref_4.student_id4 as c2
      from 
        students as ref_0
            right join students as ref_1
              right join students as ref_2
              on (ref_2.student_id3 &
-- 527173330
 ref_1.student_id3)
            on (67 <
-- 984886875
 null)
          right join students as ref_3
              left join students3 as ref_4
              on ((1=1))
            left join students as ref_5
              left join students as ref_6
              on (ref_6.student_id3 is NULL)
            on (ref_6.student_id OR
-- 593952772
 62)
          on (null AND
-- 269593952
 ref_4.ttt)
      where ((ref_2.student_id MOD
-- 667479735
 ref_4.ttt) 
          or (ref_4.ttt <=
-- 1022767348
 ref_1.student_id2)) 
        or (ref_0.student_id3 %
-- 1260645847
 ref_4.ttt)) as subq_0
where (subq_0.c0 &
-- 527173330
 (select student_id from students)
      ) 
  or (subq_0.c0 *
-- 1477465173
 coalesce(null,
      VALUES
-- 562690192
(
        subq_0.c2)))