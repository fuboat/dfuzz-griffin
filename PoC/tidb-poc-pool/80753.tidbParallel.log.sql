select  
  subq_0.c1 as c0, 
  subq_0.c2 as c1, 
  (select student_id2 from students)
     as c2, 
  subq_0.c0 as c3, 
  subq_0.c0 as c4, 
  subq_0.c2 as c5, 
  subq_0.c1 as c6, 
  subq_0.c1 as c7, 
  subq_0.c0 as c8, 
  subq_0.c2 as c9, 
  subq_0.c1 as c10, 
  subq_0.c1 as c11, 
  subq_0.c1 as c12
from 
  (select  
        ref_0.student_id3 as c0, 
        ref_2.student_id3 as c1, 
        ref_0.student_id2 as c2
      from 
        students as ref_0
            inner join students as ref_1
              right join students as ref_2
              on (ref_1.student_id = ref_2.student_id )
            on ((1<>1))
          inner join students3 as ref_3
          on ((select ttt from students3)
                 is NULL)
      where ref_3.ttt <=
-- 1346811305
 ref_3.xxxxxxxx) as subq_0
where subq_0.c2 >=
-- 1277849958
 nullif(case when null >=
-- 282828202
 (select xxxxxxxx from students3)
           then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
      ,
    YEARWEEK
-- 1831588723
(
      subq_0.c0,
      nullif(VALUES
-- 1942739003
(
          subq_0.c1),
        atan2
-- 1770479279
(
          subq_0.c0,
          subq_0.c1))))