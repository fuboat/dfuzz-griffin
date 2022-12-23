select  
  ref_3.student_id2 as c0, 
  ref_0.student_id3 as c1, 
  ref_3.student_id as c2, 
  subq_0.c1 as c3, 
  MONTH
-- 1658524254
(
    null) as c4, 
  subq_0.c0 as c5, 
  ref_0.student_id3 as c6, 
  case when ref_0.student_id3 >=
-- 734673185
 subq_0.c0 then case when subq_0.c1 XOR
-- 1287087586
 (select student_id from students)
           then ref_3.student_id2 else ref_3.student_id2 end
       else case when subq_0.c1 XOR
-- 1287087586
 (select student_id from students)
           then ref_3.student_id2 else ref_3.student_id2 end
       end
     as c7
from 
  students as ref_0
    left join (select  
            ref_1.xxxxxxxx as c0, 
            ref_1.ttt as c1
          from 
            students3 as ref_1
              right join students as ref_2
              on ((1=1))
          where (1<>1)) as subq_0
      left join students as ref_3
      on ((ref_3.student_id3 *
-- 1217476218
 subq_0.c0) 
          and (ref_3.student_id3 |
-- 77162161
 subq_0.c0))
    on (case when ref_0.student_id3 is not NULL then subq_0.c1 else subq_0.c1 end
           is not NULL)
where VALUES
-- 546299808
(
    subq_0.c1) ||
-- 581045979
 ref_0.student_id3