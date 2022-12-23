select  
  subq_0.c3 as c0, 
  subq_0.c2 as c1, 
  subq_0.c2 as c2, 
  subq_0.c0 as c3, 
  subq_0.c3 as c4, 
  subq_0.c1 as c5
from 
  (select  
        ref_1.student_id3 as c0, 
        ref_0.student_id3 as c1, 
        ref_0.student_id as c2, 
        ref_1.student_id3 as c3
      from 
        students as ref_0
          right join students as ref_1
          on ((ref_1.student_id2 >
-- 105575579
 (select xxxxxxxx from students3)
                  ) 
              or (ref_0.student_id3 MOD
-- 1411328205
 ref_0.student_id3))
      where ref_0.student_id2 <=
-- 1143408282
 VALUES
-- 1923933022
(
          ref_1.student_id3)) as subq_0
where EXISTS (
  select  
      subq_1.c3 as c0, 
      subq_0.c1 as c1, 
      subq_1.c4 as c2, 
      subq_0.c2 as c3, 
      subq_1.c0 as c4, 
      subq_1.c1 as c5, 
      (select ttt from students3)
         as c6, 
      subq_1.c2 as c7, 
      subq_0.c1 as c8, 
      subq_1.c2 as c9, 
      7 as c10, 
      (select ttt from students3)
         as c11, 
      coalesce(subq_0.c2,
        subq_0.c2) as c12
    from 
      (select  
            subq_0.c0 as c0, 
            ref_2.student_id4 as c1, 
            subq_0.c3 as c2, 
            subq_0.c2 as c3, 
            subq_0.c3 as c4, 
            ref_2.ttt as c5
          from 
            students3 as ref_2
          where ((ref_2.student_id4 is NULL) 
              or ((ref_2.ttt |
-- 606199759
 ref_2.xxxxxxxx) 
                and (subq_0.c3 <>
-- 1856669179
 ref_2.xxxxxxxx))) 
            and (((1<>1)) 
              and (ref_2.xxxxxxxx &
-- 1036140795
 subq_0.c1))) as subq_1
    where (select ttt from students3)
         /
-- 1476153275
 subq_0.c3)