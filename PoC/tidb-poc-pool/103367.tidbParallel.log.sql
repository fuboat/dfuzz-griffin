select  
  subq_0.c4 as c0, 
  ref_0.student_id as c1, 
  ref_0.student_id2 as c2, 
  subq_0.c6 as c3, 
  ref_0.student_id3 as c4
from 
  students as ref_0
    left join (select  
          ref_1.ttt as c0, 
          ref_1.xxxxxxxx as c1, 
          ref_1.ttt as c2, 
          ref_1.student_id4 as c3, 
          ref_1.ttt as c4, 
          ref_1.ttt as c5, 
          ref_1.student_id4 as c6
        from 
          students3 as ref_1
        where EXISTS (
          select  
              ref_2.student_id as c0, 
              ref_2.student_id2 as c1, 
              90 as c2, 
              57 as c3
            from 
              students as ref_2
            where (ref_1.student_id4 !=
-- 831755997
 ref_1.xxxxxxxx) 
              or (ref_1.student_id4 !=
-- 373347640
 ref_1.ttt))) as subq_0
    on (ref_0.student_id3 = subq_0.c3 )
where subq_0.c1 /
-- 1410151948
 coalesce(case when (select ttt from students3)
           &&
-- 2115172467
 70 then subq_0.c3 else subq_0.c3 end
      ,
    nullif(VALUES
-- 191860517
(
        subq_0.c3),
      ref_0.student_id3))