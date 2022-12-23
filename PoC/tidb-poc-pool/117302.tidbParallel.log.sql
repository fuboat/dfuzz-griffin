select  
  subq_0.c9 as c0, 
  subq_1.c4 as c1, 
  subq_1.c9 as c2, 
  subq_0.c9 as c3, 
  9 as c4, 
  subq_1.c8 as c5, 
  subq_1.c7 as c6
from 
  (select  
          ref_0.xxxxxxxx as c0, 
          ref_0.student_id4 as c1, 
          ref_0.xxxxxxxx as c2, 
          ref_0.xxxxxxxx as c3, 
          ref_0.student_id4 as c4, 
          100 as c5, 
          ref_0.xxxxxxxx as c6, 
          ref_0.xxxxxxxx as c7, 
          ref_0.xxxxxxxx as c8, 
          ref_0.student_id4 as c9, 
          ref_0.xxxxxxxx as c10, 
          ref_0.student_id4 as c11, 
          ref_0.student_id4 as c12, 
          ref_0.ttt as c13, 
          92 as c14
        from 
          students3 as ref_0
        where ref_0.xxxxxxxx =
-- 41780031
 ref_0.ttt) as subq_0
    left join (select  
          ref_1.student_id2 as c0, 
          ref_1.student_id3 as c1, 
          ref_1.student_id3 as c2, 
          (select student_id2 from students)
             as c3, 
          ref_1.student_id as c4, 
          coalesce(ref_1.student_id2,
            ref_1.student_id) as c5, 
          75 as c6, 
          ref_1.student_id2 as c7, 
          ref_1.student_id3 as c8, 
          ref_1.student_id3 as c9, 
          ref_1.student_id as c10, 
          ref_1.student_id3 as c11, 
          (select student_id from students)
             as c12, 
          ref_1.student_id3 as c13, 
          ref_1.student_id3 as c14, 
          ref_1.student_id as c15
        from 
          students as ref_1
        where ref_1.student_id is not NULL) as subq_1
    on (subq_0.c14 = subq_1.c0 )
where VALUES
-- 1521926649
(
    subq_0.c7) <=
-- 863465660
 case when subq_1.c5 =
-- 608794798
 subq_0.c8 then subq_1.c6 else subq_1.c6 end
    