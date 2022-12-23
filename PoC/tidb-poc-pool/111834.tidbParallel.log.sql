select  
  ref_0.student_id3 as c0, 
  pow
-- 1874586284
(
    subq_1.c1,
    subq_1.c3) as c1, 
  subq_1.c6 as c2, 
  ref_0.student_id3 as c3, 
  51 as c4, 
  encode
-- 1468759325
(
    subq_0.c1,
    subq_0.c5) as c5, 
  subq_1.c7 as c6, 
  AES_DECRYPT
-- 1691449122
(
    subq_1.c7,
    subq_0.c7) as c7
from 
  students as ref_0
      inner join (select  
            43 as c0, 
            ref_1.xxxxxxxx as c1, 
            ref_1.student_id4 as c2, 
            ref_1.student_id4 as c3, 
            ref_1.ttt as c4, 
            ref_1.ttt as c5, 
            ref_1.student_id4 as c6, 
            ref_1.xxxxxxxx as c7
          from 
            students3 as ref_1
          where ref_1.ttt &
-- 84353895
 null) as subq_0
      on (subq_0.c0 LIKE
-- 12895151
 subq_0.c7)
    right join (select  
          ref_2.student_id as c0, 
          ref_2.student_id as c1, 
          ref_2.student_id as c2, 
          (select student_id2 from students)
             as c3, 
          (select student_id2 from students)
             as c4, 
          ref_2.student_id2 as c5, 
          (select student_id2 from students)
             as c6, 
          ref_2.student_id as c7, 
          ref_2.student_id3 as c8, 
          ref_2.student_id as c9, 
          ref_2.student_id3 as c10
        from 
          students as ref_2
        where null &
-- 1469348094
 ref_2.student_id) as subq_1
    on (subq_0.c1 <>
-- 1176911340
 subq_0.c4)
where subq_0.c7 %
-- 135497281
 coalesce(VALUES
-- 298662559
(
      subq_0.c5),
    subq_0.c5)