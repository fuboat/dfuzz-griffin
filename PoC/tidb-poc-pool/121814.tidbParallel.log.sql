select  
  power
-- 607776205
(
    subq_1.c0,
    subq_1.c2) as c0, 
  subq_1.c2 as c1, 
  (select xxxxxxxx from students3)
     as c2, 
  subq_1.c2 as c3
from 
  (select  
        subq_0.c15 as c0, 
        subq_0.c5 as c1, 
        subq_0.c14 as c2
      from 
        (select distinct 
              ref_1.student_id3 as c0, 
              (select student_id4 from students3)
                 as c1, 
              ref_0.ttt as c2, 
              ref_0.ttt as c3, 
              ref_0.student_id4 as c4, 
              (select ttt from students3)
                 as c5, 
              ref_1.student_id3 as c6, 
              (select ttt from students3)
                 as c7, 
              ref_2.xxxxxxxx as c8, 
              ref_2.ttt as c9, 
              ref_0.xxxxxxxx as c10, 
              (select student_id3 from students)
                 as c11, 
              ref_0.ttt as c12, 
              ref_1.student_id3 as c13, 
              ref_0.xxxxxxxx as c14, 
              ref_1.student_id2 as c15
            from 
              students3 as ref_0
                inner join students as ref_1
                  right join students3 as ref_2
                  on (ref_1.student_id2 = ref_2.student_id4 )
                on ((select xxxxxxxx from students3)
                       *
-- 1079945681
 ref_2.ttt)
            where (1=1)) as subq_0
      where case when EXISTS (
            select  
                subq_0.c4 as c0
              from 
                students as ref_3
                  inner join students as ref_4
                  on ((subq_0.c8 &&
-- 1989376720
 subq_0.c1) 
                      or (null <
-- 1483200960
 ref_4.student_id))
              where subq_0.c8 *
-- 1351629795
 subq_0.c4) then subq_0.c15 else subq_0.c15 end
           AND
-- 2012418362
 subq_0.c7) as subq_1
where (select student_id from students)
     LIKE
-- 1369529120
 case when (1<>1) then nullif(subq_1.c2,
      VALUES
-- 841463221
(
        subq_1.c0)) else nullif(subq_1.c2,
      VALUES
-- 841463221
(
        subq_1.c0)) end
    