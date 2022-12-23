select  
  subq_0.c3 as c0, 
  subq_0.c3 as c1, 
  subq_0.c4 as c2, 
  subq_0.c0 as c3, 
  decode
-- 1511122980
(
    subq_0.c5,
    (select student_id from students)
      ) as c4, 
  subq_0.c1 as c5, 
  (select student_id from students)
     as c6, 
  subq_0.c5 as c7, 
  subq_0.c2 as c8, 
  subq_0.c0 as c9, 
  subq_0.c2 as c10, 
  subq_0.c0 as c11
from 
  (select  
        ref_2.student_id2 as c0, 
        ref_1.student_id4 as c1, 
        ref_3.student_id as c2, 
        ref_3.student_id2 as c3, 
        ref_1.ttt as c4, 
        ref_2.student_id3 as c5, 
        ref_0.ttt as c6
      from 
        students3 as ref_0
            right join students3 as ref_1
            on (ref_0.xxxxxxxx <=
-- 619290071
 ref_0.student_id4)
          right join students as ref_2
            inner join students as ref_3
            on ((1=1))
          on (((1=1)) 
              or (ref_1.ttt ||
-- 2143124030
 ref_0.xxxxxxxx))
      where ref_2.student_id2 is not NULL) as subq_0
where ((nullif(VALUES
-- 395738724
(
          subq_0.c5),
        (select xxxxxxxx from students3)
          ) |
-- 257675105
 subq_0.c6) 
    or (92 /
-- 1350573793
 subq_0.c1)) 
  or ((EXISTS (
      select  
          subq_0.c3 as c0, 
          ref_4.student_id3 as c1, 
          subq_0.c1 as c2, 
          81 as c3, 
          subq_0.c5 as c4, 
          (select student_id from students)
             as c5, 
          ref_4.student_id3 as c6
        from 
          students as ref_4
        where subq_0.c6 XOR
-- 1282648518
 subq_0.c0)) 
    and ((subq_0.c5 /
-- 1350573793
 subq_0.c5) 
      or (((1<>1)) 
        or (subq_0.c0 <
-- 1820388464
 DATE_FORMAT
-- 1704572553
(
            (select xxxxxxxx from students3)
              ,
            subq_0.c6)))))