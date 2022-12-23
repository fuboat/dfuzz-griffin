select  
  nullif(subq_1.c2,
    subq_1.c2) as c0, 
  subq_1.c2 as c1, 
  ref_0.ttt as c2, 
  IS_UUID
-- 271826264
(
    subq_1.c0) as c3, 
  ref_2.student_id3 as c4, 
  ref_2.student_id3 as c5
from 
  students3 as ref_0
    right join (select  
            ref_1.student_id2 as c0, 
            ref_1.student_id3 as c1, 
            ref_1.student_id2 as c2
          from 
            students as ref_1
          where (select ttt from students3)
               /
-- 771151432
 ref_1.student_id2) as subq_0
      right join students as ref_2
        left join (select  
              ref_3.xxxxxxxx as c0, 
              ref_3.xxxxxxxx as c1, 
              ref_3.student_id4 as c2, 
              (select student_id3 from students)
                 as c3
            from 
              students3 as ref_3
            where ref_3.student_id4 is not NULL) as subq_1
        on (ref_2.student_id = subq_1.c2 )
      on (subq_1.c1 =
-- 231602422
 ref_2.student_id2)
    on (ref_0.xxxxxxxx <>
-- 625032172
 subq_1.c0)
where VALUES
-- 395738724
(
    subq_0.c0) >
-- 105575579
 subq_1.c0