select  
  29 as c0, 
  68 as c1, 
  ref_1.student_id as c2, 
  subq_0.c7 as c3, 
  ref_1.student_id2 as c4, 
  ref_1.student_id3 as c5, 
  ref_1.student_id as c6, 
  coalesce(case when (subq_0.c6 &&
-- 904025748
 subq_0.c2) 
        or ((EXISTS (
            select  
                subq_0.c2 as c0, 
                subq_0.c14 as c1, 
                ref_2.student_id2 as c2, 
                ref_2.student_id2 as c3
              from 
                students as ref_2
              where ref_1.student_id3 is not NULL)) 
          or (subq_0.c9 ^
-- 1837615854
 subq_0.c14)) then subq_0.c0 else subq_0.c0 end
      ,
    subq_0.c9) as c7, 
  subq_0.c6 as c8
from 
  (select  
          91 as c0, 
          ref_0.xxxxxxxx as c1, 
          ref_0.ttt as c2, 
          ref_0.student_id4 as c3, 
          ref_0.ttt as c4, 
          ref_0.student_id4 as c5, 
          ref_0.xxxxxxxx as c6, 
          ref_0.ttt as c7, 
          ref_0.xxxxxxxx as c8, 
          ref_0.student_id4 as c9, 
          ref_0.ttt as c10, 
          ref_0.ttt as c11, 
          ref_0.ttt as c12, 
          ref_0.xxxxxxxx as c13, 
          ref_0.ttt as c14
        from 
          students3 as ref_0
        where (ref_0.xxxxxxxx is not NULL) 
          and (ref_0.ttt LIKE
-- 1768317331
 ref_0.xxxxxxxx)) as subq_0
    right join students as ref_1
    on (subq_0.c7 <
-- 1483152171
 subq_0.c4)
where ((subq_0.c8 &&
-- 1012454475
 subq_0.c1) 
    and (subq_0.c0 %
-- 536729693
 VALUES
-- 447280816
(
        subq_0.c8))) 
  or (subq_0.c6 %
-- 220757216
 case when (select xxxxxxxx from students3)
           |
-- 1860434363
 subq_0.c0 then ref_1.student_id2 else ref_1.student_id2 end
      )