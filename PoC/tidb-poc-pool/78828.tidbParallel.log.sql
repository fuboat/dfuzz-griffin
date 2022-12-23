select  
  subq_1.c0 as c0, 
  (select student_id4 from students3)
     as c1, 
  (select student_id3 from students)
     as c2, 
  subq_1.c12 as c3, 
  case when subq_1.c11 is NULL then subq_1.c9 else subq_1.c9 end
     as c4, 
  subq_1.c2 as c5, 
  subq_1.c7 as c6, 
  subq_1.c8 as c7
from 
  (select  
        subq_0.c1 as c0, 
        subq_0.c1 as c1, 
        subq_0.c0 as c2, 
        subq_0.c3 as c3, 
        subq_0.c4 as c4, 
        (select ttt from students3)
           as c5, 
        subq_0.c3 as c6, 
        subq_0.c1 as c7, 
        subq_0.c1 as c8, 
        subq_0.c3 as c9, 
        subq_0.c3 as c10, 
        subq_0.c3 as c11, 
        subq_0.c4 as c12, 
        subq_0.c2 as c13, 
        subq_0.c3 as c14, 
        subq_0.c1 as c15
      from 
        (select  
              ref_0.student_id2 as c0, 
              ref_1.student_id3 as c1, 
              ref_1.student_id3 as c2, 
              ref_2.ttt as c3, 
              ref_0.student_id2 as c4
            from 
              students as ref_0
                right join students as ref_1
                  left join students3 as ref_2
                  on (ref_2.xxxxxxxx XOR
-- 384955720
 ref_2.student_id4)
                on (ref_2.ttt <>
-- 1509307084
 ref_2.xxxxxxxx)
            where ((1<>1)) 
              or (EXISTS (
                select  
                    ref_1.student_id2 as c0, 
                    ref_3.student_id2 as c1, 
                    ref_1.student_id3 as c2, 
                    80 as c3, 
                    ref_0.student_id2 as c4, 
                    (select student_id3 from students)
                       as c5, 
                    ref_1.student_id3 as c6
                  from 
                    students as ref_3
                  where ref_3.student_id2 |
-- 1285159692
 ref_2.ttt))) as subq_0
      where subq_0.c3 %
-- 1119639611
 VALUES
-- 1631876526
(
          subq_0.c3)) as subq_1
where EXISTS (
  select  
      subq_1.c14 as c0, 
      ref_4.student_id4 as c1, 
      ref_4.student_id4 as c2, 
      coalesce(subq_1.c3,
        subq_1.c14) as c3, 
      ref_4.xxxxxxxx as c4, 
      subq_1.c14 as c5, 
      ref_4.xxxxxxxx as c6
    from 
      students3 as ref_4
    where (subq_1.c11 |
-- 1176604391
 (select ttt from students3)
          ) 
      and (ref_4.ttt is NULL))