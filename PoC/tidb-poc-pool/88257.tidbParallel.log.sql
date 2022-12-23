select  
  case when ref_1.xxxxxxxx <>
-- 387451659
 ref_1.xxxxxxxx then subq_0.c3 else subq_0.c3 end
     as c0, 
  subq_0.c4 as c1
from 
  (select  
          (select student_id2 from students)
             as c0, 
          ref_0.student_id2 as c1, 
          ref_0.student_id2 as c2, 
          ref_0.student_id2 as c3, 
          ref_0.student_id3 as c4, 
          ref_0.student_id2 as c5, 
          ref_0.student_id2 as c6, 
          ref_0.student_id2 as c7, 
          ref_0.student_id2 as c8, 
          ref_0.student_id3 as c9
        from 
          students as ref_0
        where null |
-- 1344593499
 (select ttt from students3)
            ) as subq_0
    right join students3 as ref_1
    on ((select student_id4 from students3)
           XOR
-- 1584710873
 (select ttt from students3)
          )
where subq_0.c1 &
-- 1889947178
 nullif(ref_1.ttt,
    VALUES
-- 1001271361
(
      ref_1.xxxxxxxx))