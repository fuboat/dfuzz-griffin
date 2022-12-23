select  
  subq_1.c0 as c0, 
  subq_1.c1 as c1, 
  subq_1.c0 as c2
from 
  (select  
        ref_2.student_id as c0, 
        ref_2.student_id2 as c1
      from 
        (select  
                ref_0.student_id4 as c0, 
                ref_0.xxxxxxxx as c1, 
                ref_0.student_id4 as c2, 
                ref_0.ttt as c3, 
                ref_0.xxxxxxxx as c4, 
                ref_0.ttt as c5, 
                ref_0.xxxxxxxx as c6, 
                ref_0.student_id4 as c7, 
                (select student_id from students)
                   as c8, 
                ref_0.student_id4 as c9, 
                ref_0.xxxxxxxx as c10
              from 
                students3 as ref_0
              where EXISTS (
                select  
                    ref_0.xxxxxxxx as c0, 
                    ref_1.student_id3 as c1, 
                    ref_1.student_id as c2, 
                    ref_1.student_id as c3, 
                    ref_0.xxxxxxxx as c4, 
                    ref_0.xxxxxxxx as c5, 
                    ref_0.student_id4 as c6, 
                    ref_1.student_id as c7
                  from 
                    students as ref_1
                  where ref_1.student_id3 is NULL)) as subq_0
          left join students as ref_2
            inner join students3 as ref_3
            on (ref_2.student_id2 = ref_3.student_id4 )
          on (ref_2.student_id2 >
-- 1799419879
 subq_0.c4)
      where ref_3.ttt %
-- 831755997
 VALUES
-- 456926754
(
          ref_2.student_id)) as subq_1
where coalesce((select ttt from students3)
      ,
    (select ttt from students3)
      ) <>
-- 546677694
 case when subq_1.c0 is NULL then null else null end
    