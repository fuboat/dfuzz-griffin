select  
  subq_1.c12 as c0, 
  subq_1.c11 as c1, 
  nullif(subq_1.c1,
    subq_1.c0) as c2, 
  subq_1.c6 as c3, 
  subq_1.c9 as c4
from 
  (select  
        55 as c0, 
        ref_1.student_id4 as c1, 
        subq_0.c0 as c2, 
        ref_1.ttt as c3, 
        ref_1.xxxxxxxx as c4, 
        ref_1.xxxxxxxx as c5, 
        ref_1.student_id4 as c6, 
        ref_1.student_id4 as c7, 
        ref_1.ttt as c8, 
        subq_0.c13 as c9, 
        subq_0.c10 as c10, 
        subq_0.c5 as c11, 
        ref_1.student_id4 as c12
      from 
        (select  
                ref_0.student_id2 as c0, 
                25 as c1, 
                ref_0.student_id2 as c2, 
                ref_0.student_id3 as c3, 
                ref_0.student_id as c4, 
                62 as c5, 
                ref_0.student_id2 as c6, 
                ref_0.student_id2 as c7, 
                ref_0.student_id3 as c8, 
                ref_0.student_id2 as c9, 
                ref_0.student_id2 as c10, 
                ref_0.student_id2 as c11, 
                ref_0.student_id as c12, 
                ref_0.student_id3 as c13, 
                ref_0.student_id3 as c14, 
                ref_0.student_id3 as c15
              from 
                students as ref_0
              where null ||
-- 262692685
 (select ttt from students3)
                  ) as subq_0
          right join students3 as ref_1
          on ((ref_1.xxxxxxxx XOR
-- 1983228458
 ref_1.xxxxxxxx) 
              or ((subq_0.c7 &&
-- 364228444
 subq_0.c6) 
                and (subq_0.c1 LIKE
-- 1583571043
 subq_0.c14)))
      where ref_1.xxxxxxxx =
-- 846811127
 ref_1.xxxxxxxx) as subq_1
where coalesce(VALUES
-- 1449508341
(
      subq_1.c3),
    subq_1.c11) >=
-- 1520223205
 null