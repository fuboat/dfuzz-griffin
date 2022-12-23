select  
  (select ttt from students3)
     as c0, 
  ref_0.student_id4 as c1, 
  ref_0.xxxxxxxx as c2, 
  subq_0.c2 as c3, 
  ref_0.xxxxxxxx as c4, 
  subq_0.c10 as c5, 
  ref_0.xxxxxxxx as c6, 
  subq_0.c3 as c7, 
  ref_0.ttt as c8, 
  subq_0.c6 as c9, 
  18 as c10, 
  repeat
-- 1785557508
(
    ref_0.xxxxxxxx,
    subq_0.c5) as c11, 
  subq_0.c9 as c12, 
  nullif(coalesce(subq_0.c6,
      (select student_id from students)
        ),
    subq_0.c4) as c13, 
  subq_0.c7 as c14, 
  (select student_id2 from students)
     as c15, 
  subq_0.c8 as c16, 
  subq_0.c3 as c17, 
  ref_0.student_id4 as c18, 
  ref_0.xxxxxxxx as c19, 
  ref_0.student_id4 as c20
from 
  students3 as ref_0
    right join (select  
          (select xxxxxxxx from students3)
             as c0, 
          ref_1.student_id2 as c1, 
          76 as c2, 
          ref_1.student_id3 as c3, 
          ref_1.student_id2 as c4, 
          ref_1.student_id3 as c5, 
          ref_1.student_id2 as c6, 
          (select ttt from students3)
             as c7, 
          ref_1.student_id as c8, 
          ref_1.student_id3 as c9, 
          ref_1.student_id as c10
        from 
          students as ref_1
        where ref_1.student_id2 ||
-- 1576223060
 ref_1.student_id2) as subq_0
    on (subq_0.c5 is not NULL)
where VALUES
-- 218233570
(
    ref_0.ttt) <=
-- 1780345318
 ref_0.xxxxxxxx