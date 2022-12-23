select  
  ref_0.student_id4 as c0, 
  ref_0.ttt as c1, 
  subq_0.c0 as c2, 
  40 as c3, 
  ref_0.xxxxxxxx as c4, 
  subq_0.c0 as c5, 
  ref_0.student_id4 as c6, 
  ref_0.student_id4 as c7, 
  ref_0.xxxxxxxx as c8, 
  subq_0.c0 as c9, 
  subq_0.c0 as c10, 
  coalesce(subq_0.c0,
    subq_0.c0) as c11, 
  19 as c12, 
  subq_0.c1 as c13
from 
  students3 as ref_0
    right join (select  
          ref_2.ttt as c0, 
          ref_2.xxxxxxxx as c1
        from 
          students3 as ref_1
            left join students3 as ref_2
            on (ref_1.ttt is not NULL)
        where ref_2.ttt <>
-- 707900973
 (select ttt from students3)
            ) as subq_0
    on ((select xxxxxxxx from students3)
           OR
-- 104152274
 ref_0.xxxxxxxx)
where (power
-- 1535547597
(
      ref_0.xxxxxxxx,
      ref_0.student_id4) <
-- 740759355
 VALUES
-- 1851329519
(
      subq_0.c1)) 
  or ((case when subq_0.c1 is NULL then ref_0.student_id4 else ref_0.student_id4 end
         &&
-- 364228444
 ref_0.ttt) 
    or ((ref_0.xxxxxxxx !=
-- 1801979802
 ref_0.xxxxxxxx) 
      or (EXISTS (
        select  
            subq_0.c0 as c0, 
            ref_4.student_id3 as c1, 
            ref_0.ttt as c2, 
            ref_4.student_id2 as c3, 
            ref_4.student_id2 as c4, 
            ref_4.student_id3 as c5, 
            ref_0.student_id4 as c6, 
            ref_4.student_id2 as c7, 
            subq_0.c1 as c8
          from 
            students3 as ref_3
              inner join students as ref_4
              on (ref_3.ttt is not NULL)
          where 67 =
-- 1335939811
 ref_3.xxxxxxxx))))