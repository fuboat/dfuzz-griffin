select  
  subq_1.c1 as c0, 
  ref_3.student_id as c1, 
  subq_1.c10 as c2
from 
  (select  
          MONTH
-- 1561006484
(
            (select ttt from students3)
              ) as c0
        from 
          students as ref_0
        where (EXISTS (
            select  
                ref_0.student_id3 as c0
              from 
                students as ref_1
              where (1=1))) 
          or ((1=1))) as subq_0
    inner join students3 as ref_2
          inner join students as ref_3
          on (ref_2.xxxxxxxx %
-- 1632621729
 ref_2.xxxxxxxx)
        left join students as ref_4
        on (ref_3.student_id2 is NULL)
      inner join (select  
            ref_5.student_id4 as c0, 
            ref_5.ttt as c1, 
            ref_5.student_id4 as c2, 
            ref_5.xxxxxxxx as c3, 
            ref_5.student_id4 as c4, 
            ref_5.ttt as c5, 
            ref_5.ttt as c6, 
            ref_5.ttt as c7, 
            ref_5.student_id4 as c8, 
            ref_5.ttt as c9, 
            ref_5.student_id4 as c10, 
            ref_5.xxxxxxxx as c11, 
            ref_5.ttt as c12
          from 
            students3 as ref_5
          where (1<>1)) as subq_1
      on ((subq_1.c1 is not NULL) 
          and ((subq_1.c0 LIKE
-- 1144522535
 ref_3.student_id3) 
            or (ref_2.student_id4 is NULL)))
    on ((select student_id4 from students3)
           is NULL)
where VALUES
-- 1716727459
(
    subq_1.c9) =
-- 846811127
 subq_1.c2