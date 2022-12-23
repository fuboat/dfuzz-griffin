select  
  subq_1.c1 as c0, 
  ref_1.student_id as c1
from 
  (select  
            ref_0.student_id as c0, 
            ref_0.student_id3 as c1, 
            ref_0.student_id2 as c2, 
            ref_0.student_id2 as c3, 
            ref_0.student_id as c4, 
            ref_0.student_id3 as c5, 
            ref_0.student_id2 as c6, 
            ref_0.student_id as c7, 
            ref_0.student_id2 as c8, 
            ref_0.student_id as c9, 
            ref_0.student_id as c10, 
            ref_0.student_id2 as c11, 
            ref_0.student_id as c12, 
            ref_0.student_id3 as c13, 
            ref_0.student_id3 as c14
          from 
            students as ref_0
          where (select ttt from students3)
               %
-- 1914544919
 null) as subq_0
      right join students as ref_1
      on (subq_0.c6 = ref_1.student_id )
    left join (select  
          ref_2.ttt as c0, 
          ref_2.xxxxxxxx as c1, 
          ref_2.xxxxxxxx as c2
        from 
          students3 as ref_2
        where ref_2.ttt is NULL) as subq_1
    on (subq_0.c5 is not NULL)
where ((POWER
-- 1120090212
(
        subq_0.c9,
        subq_1.c0) <
-- 1034949299
 coalesce(subq_1.c2,
        subq_1.c2)) 
    or (null AND
-- 332266748
 subq_1.c1)) 
  or ((subq_1.c0 MOD
-- 1433102829
 ref_1.student_id) 
    and (VALUES
-- 917073764
(
        subq_1.c0) is NULL))