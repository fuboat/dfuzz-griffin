select  
  subq_2.c0 as c0, 
  subq_1.c5 as c1
from 
  (select  
            ref_0.student_id4 as c0, 
            ref_0.xxxxxxxx as c1, 
            ref_0.xxxxxxxx as c2, 
            ref_0.student_id4 as c3, 
            ref_0.ttt as c4, 
            ref_0.student_id4 as c5
          from 
            students3 as ref_0
          where ref_0.xxxxxxxx /
-- 1987231011
 ref_0.student_id4) as subq_0
      left join (select  
            ref_1.ttt as c0, 
            ref_1.ttt as c1, 
            ref_2.student_id as c2, 
            ref_1.xxxxxxxx as c3, 
            ref_1.ttt as c4, 
            (select ttt from students3)
               as c5, 
            (select student_id from students)
               as c6, 
            1 as c7, 
            ref_1.ttt as c8, 
            ref_1.ttt as c9
          from 
            students3 as ref_1
              inner join students as ref_2
              on (ref_1.student_id4 = ref_2.student_id )
          where ref_2.student_id2 OR
-- 1314218593
 ref_1.xxxxxxxx) as subq_1
      on (subq_0.c3 is NULL)
    right join (select  
          ref_3.student_id2 as c0, 
          ref_3.student_id3 as c1
        from 
          students as ref_3
        where ref_3.student_id is NULL) as subq_2
    on (subq_1.c6 is not NULL)
where (null <
-- 1272469786
 subq_1.c0) 
  or ((EXISTS (
      select  
          subq_0.c3 as c0, 
          subq_1.c0 as c1, 
          subq_0.c4 as c2, 
          subq_1.c8 as c3, 
          ref_4.student_id as c4, 
          subq_2.c1 as c5, 
          subq_1.c3 as c6, 
          ref_5.student_id3 as c7, 
          (select ttt from students3)
             as c8, 
          subq_2.c0 as c9, 
          subq_0.c5 as c10, 
          ref_4.student_id as c11, 
          74 as c12
        from 
          students as ref_4
            right join students as ref_5
            on (subq_1.c2 ^
-- 1635550270
 subq_1.c1)
        where subq_1.c3 %
-- 572660336
 subq_0.c1)) 
    and (null >=
-- 2118421993
 VALUES
-- 146266066
(
        subq_0.c1)))