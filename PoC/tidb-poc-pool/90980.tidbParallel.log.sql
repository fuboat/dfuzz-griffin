select  
  ref_4.student_id3 as c0, 
  ref_3.student_id as c1, 
  ref_3.student_id as c2
from 
  students as ref_0
    left join (select  
            ref_1.student_id3 as c0, 
            (select student_id4 from students3)
               as c1, 
            ref_1.student_id as c2, 
            ref_2.ttt as c3, 
            ref_2.ttt as c4, 
            ref_1.student_id3 as c5, 
            66 as c6, 
            (select xxxxxxxx from students3)
               as c7, 
            ref_1.student_id as c8, 
            ref_2.xxxxxxxx as c9, 
            9 as c10, 
            ref_2.student_id4 as c11, 
            (select ttt from students3)
               as c12, 
            ref_1.student_id as c13
          from 
            students as ref_1
              inner join students3 as ref_2
              on ((1<>1))
          where ref_1.student_id2 &
-- 709393584
 ref_2.student_id4) as subq_0
      inner join students as ref_3
        right join students as ref_4
        on (ref_3.student_id2 ||
-- 765326717
 ref_4.student_id2)
      on (subq_0.c9 is not NULL)
    on (subq_0.c3 =
-- 1562402336
 ref_3.student_id)
where (VALUES
-- 1594643385
(
      subq_0.c12) LIKE
-- 669908538
 subq_0.c7) 
  or ((1=1))