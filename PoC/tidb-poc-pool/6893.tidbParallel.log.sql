select  
  (select student_id2 from students)
     as c0, 
  subq_1.c3 as c1, 
  subq_1.c5 as c2, 
  case when nullif(subq_1.c5,
        subq_1.c1) >
-- 1056938541
 subq_1.c2 then ref_0.student_id else ref_0.student_id end
     as c3, 
  ref_0.student_id3 as c4, 
  subq_1.c3 as c5, 
  subq_1.c1 as c6, 
  ref_0.student_id3 as c7, 
  subq_1.c0 as c8, 
  subq_1.c1 as c9, 
  WEEKOFYEAR
-- 250487081
(
    subq_1.c5) as c10, 
  ref_0.student_id as c11, 
  ref_0.student_id3 as c12, 
  ref_0.student_id3 as c13, 
  (select student_id from students)
     as c14, 
  ref_0.student_id2 as c15
from 
  students as ref_0
    left join (select  
          subq_0.c3 as c0, 
          subq_0.c1 as c1, 
          subq_0.c6 as c2, 
          subq_0.c2 as c3, 
          28 as c4, 
          subq_0.c4 as c5
        from 
          (select  
                ref_1.ttt as c0, 
                ref_2.xxxxxxxx as c1, 
                ref_2.student_id4 as c2, 
                ref_1.student_id4 as c3, 
                ref_1.xxxxxxxx as c4, 
                ref_1.student_id4 as c5, 
                ref_1.ttt as c6
              from 
                students3 as ref_1
                  inner join students3 as ref_2
                  on (ref_1.student_id4 is NULL)
              where ref_1.xxxxxxxx AND
-- 165669314
 ref_1.ttt) as subq_0
        where subq_0.c5 is NULL) as subq_1
    on ((EXISTS (
          select  
              subq_1.c3 as c0, 
              ref_3.ttt as c1, 
              ref_3.ttt as c2, 
              ref_0.student_id2 as c3, 
              ref_3.xxxxxxxx as c4, 
              subq_1.c5 as c5
            from 
              students3 as ref_3
            where ref_3.student_id4 is not NULL)) 
        and ((select ttt from students3)
             %
-- 410407814
 ref_0.student_id2))
where VALUES
-- 859154317
(
    subq_1.c2) |
-- 1638098093
 subq_1.c4