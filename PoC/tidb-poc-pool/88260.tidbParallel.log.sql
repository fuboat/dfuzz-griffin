select  
  (select student_id2 from students)
     as c0, 
  BIN_TO_UUID
-- 10150109
(
    null) as c1, 
  subq_0.c0 as c2, 
  49 as c3, 
  (select student_id from students)
     as c4, 
  subq_0.c0 as c5, 
  subq_0.c0 as c6, 
  subq_1.c5 as c7, 
  subq_0.c0 as c8, 
  subq_0.c0 as c9, 
  48 as c10, 
  case when subq_1.c4 is not NULL then JSON_MERGE
-- 53476175
(
      subq_0.c0,
      null) else JSON_MERGE
-- 53476175
(
      subq_0.c0,
      null) end
     as c11
from 
  (select  
          ref_0.student_id2 as c0
        from 
          students as ref_0
        where (select ttt from students3)
             <>
-- 1642548899
 ref_0.student_id3) as subq_0
    right join (select  
          ref_1.ttt as c0, 
          ref_2.ttt as c1, 
          ref_1.xxxxxxxx as c2, 
          ref_2.xxxxxxxx as c3, 
          ref_2.xxxxxxxx as c4, 
          ref_1.student_id4 as c5, 
          ref_1.ttt as c6
        from 
          students3 as ref_1
            right join students3 as ref_2
            on (((1=1)) 
                or ((1<>1)))
        where ref_1.xxxxxxxx is NULL) as subq_1
    on (subq_1.c1 is NULL)
where VALUES
-- 420544861
(
    subq_1.c5) =
-- 382697713
 subq_0.c0