select  
  (select student_id3 from students)
     as c0, 
  subq_1.c10 as c1, 
  subq_1.c5 as c2, 
  subq_1.c14 as c3, 
  case when subq_1.c7 is not NULL then subq_1.c4 else subq_1.c4 end
     as c4, 
  subq_1.c11 as c5
from 
  (select  
        ref_0.student_id4 as c0, 
        ref_0.student_id4 as c1, 
        ref_0.xxxxxxxx as c2, 
        subq_0.c0 as c3, 
        subq_0.c0 as c4, 
        subq_0.c0 as c5, 
        ref_0.xxxxxxxx as c6, 
        subq_0.c0 as c7, 
        ref_0.ttt as c8, 
        ref_0.ttt as c9, 
        subq_0.c0 as c10, 
        subq_0.c0 as c11, 
        ref_0.xxxxxxxx as c12, 
        subq_0.c0 as c13, 
        81 as c14
      from 
        students3 as ref_0
          left join (select  
                ref_1.student_id as c0
              from 
                students as ref_1
              where ref_1.student_id3 is NULL) as subq_0
          on ((subq_0.c0 is NULL) 
              or (subq_0.c0 is NULL))
      where ref_0.student_id4 &&
-- 1394755390
 ref_0.ttt) as subq_1
where case when (subq_1.c9 &&
-- 1540231841
 subq_1.c12) 
      or ((1<>1)) then subq_1.c5 else subq_1.c5 end
     MOD
-- 1193229728
 VALUES
-- 508741387
(
    subq_1.c2)