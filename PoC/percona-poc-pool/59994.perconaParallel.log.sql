select  
  56 as c0
from 
  (select  
        subq_0.c0 as c0, 
        subq_0.c0 as c1, 
        77 as c2, 
        subq_0.c0 as c3, 
        subq_0.c0 as c4, 
        subq_0.c0 as c5, 
        subq_0.c0 as c6, 
        subq_0.c0 as c7, 
        subq_0.c0 as c8, 
        (select ttt from students3)
           as c9, 
        1 as c10, 
        subq_0.c0 as c11, 
        subq_0.c0 as c12, 
        ST_InteriorRingN
-- 63820751
(
          case when EXISTS (
              select  
                  ref_2.ttt as c0, 
                  subq_0.c0 as c1, 
                  ref_2.ttt as c2, 
                  ref_2.xxxxxxxx as c3, 
                  subq_0.c0 as c4
                from 
                  students3 as ref_2
                where ref_2.ttt ||
-- 540701338
 ref_2.xxxxxxxx) then null else null end
            ,
          (select student_id4 from students3)
            ) as c13, 
        subq_0.c0 as c14
      from 
        (select  
              (select student_id4 from students3)
                 as c0
            from 
              students as ref_0
                left join students as ref_1
                on ((null !=
-- 1456791636
 ref_0.student_id) 
                    or (ref_0.student_id &
-- 916610848
 (select xxxxxxxx from students3)
                        ))
            where ref_0.student_id3 >
-- 1048987932
 ref_1.student_id) as subq_0
      where EXISTS (
        select  
            subq_0.c0 as c0, 
            ref_4.xxxxxxxx as c1, 
            ref_3.xxxxxxxx as c2
          from 
            students3 as ref_3
              left join students3 as ref_4
              on (ref_4.ttt is not NULL)
          where ref_4.ttt &
-- 1887500069
 ref_3.xxxxxxxx)) as subq_1
where (select xxxxxxxx from students3)
     *
-- 1601169228
 nullif(subq_1.c0,
    subq_1.c14)