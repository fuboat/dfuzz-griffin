select  
  subq_1.c2 as c0, 
  (select student_id4 from students3)
     as c1, 
  subq_1.c0 as c2, 
  ref_0.student_id4 as c3, 
  ref_0.xxxxxxxx as c4
from 
  students3 as ref_0
      right join (select distinct 
            ref_1.student_id3 as c0, 
            ref_1.student_id3 as c1, 
            ref_1.student_id3 as c2, 
            ref_1.student_id as c3
          from 
            students as ref_1
          where ((ref_1.student_id |
-- 1965421244
 (select xxxxxxxx from students3)
                  ) 
              and ((1<>1))) 
            or ((ref_1.student_id3 XOR
-- 1899058025
 ref_1.student_id3) 
              or ((select xxxxxxxx from students3)
                   XOR
-- 1026413173
 (select xxxxxxxx from students3)
                  ))) as subq_0
      on (ref_0.student_id4 = subq_0.c0 )
    right join (select  
          ref_2.xxxxxxxx as c0, 
          ref_2.student_id4 as c1, 
          ref_2.xxxxxxxx as c2, 
          ref_2.student_id4 as c3, 
          ref_2.ttt as c4
        from 
          students3 as ref_2
        where ref_2.ttt <>
-- 824272813
 ref_2.student_id4) as subq_1
    on (null |
-- 1543324176
 subq_0.c3)
where ref_0.student_id4 ||
-- 1646478179
 coalesce(VALUES
-- 420544861
(
      subq_1.c4),
    subq_1.c4)