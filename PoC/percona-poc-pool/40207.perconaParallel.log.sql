select  
  TIMESTAMP
-- 29640122
(
    subq_1.c0) as c0
from 
  (select  
        subq_0.c1 as c0, 
        coalesce(subq_0.c2,
          subq_0.c2) as c1, 
        subq_0.c0 as c2, 
        subq_0.c2 as c3, 
        subq_0.c0 as c4, 
        subq_0.c8 as c5, 
        st_symdifference
-- 1589337895
(
          subq_0.c2,
          subq_0.c9) as c6, 
        subq_0.c3 as c7, 
        subq_0.c1 as c8, 
        st_polyfromtext
-- 741836053
(
          subq_0.c0) as c9, 
        case when EXISTS (
            select  
                ref_1.xxxxxxxx as c0, 
                subq_0.c0 as c1, 
                ref_1.xxxxxxxx as c2, 
                ref_1.xxxxxxxx as c3, 
                ref_1.student_id4 as c4, 
                ref_1.xxxxxxxx as c5, 
                86 as c6, 
                ref_1.ttt as c7, 
                (select student_id2 from students)
                   as c8, 
                ref_1.student_id4 as c9
              from 
                students3 as ref_1
              where ref_1.student_id4 is NULL) then (select student_id3 from students)
             else (select student_id3 from students)
             end
           as c10, 
        subq_0.c6 as c11, 
        subq_0.c0 as c12
      from 
        (select  
              (select student_id3 from students)
                 as c0, 
              ref_0.xxxxxxxx as c1, 
              ref_0.ttt as c2, 
              (select student_id4 from students3)
                 as c3, 
              ref_0.ttt as c4, 
              ref_0.xxxxxxxx as c5, 
              ref_0.ttt as c6, 
              ref_0.student_id4 as c7, 
              ref_0.xxxxxxxx as c8, 
              ref_0.ttt as c9
            from 
              students3 as ref_0
            where (select xxxxxxxx from students3)
                 |
-- 161302472
 ref_0.ttt) as subq_0
      where nullif(case when subq_0.c0 is NULL then subq_0.c3 else subq_0.c3 end
            ,
          case when EXISTS (
              select  
                  ref_2.student_id2 as c0, 
                  subq_0.c6 as c1, 
                  72 as c2, 
                  subq_0.c1 as c3, 
                  subq_0.c7 as c4, 
                  subq_0.c3 as c5, 
                  subq_0.c2 as c6, 
                  ref_2.student_id as c7, 
                  subq_0.c8 as c8, 
                  ref_2.student_id2 as c9, 
                  ref_2.student_id as c10, 
                  subq_0.c2 as c11, 
                  ref_2.student_id3 as c12, 
                  subq_0.c9 as c13, 
                  ref_2.student_id as c14, 
                  ref_2.student_id3 as c15, 
                  (select student_id3 from students)
                     as c16, 
                  subq_0.c4 as c17, 
                  subq_0.c5 as c18
                from 
                  students as ref_2
                where subq_0.c2 MOD
-- 1957856749
 ref_2.student_id2) then subq_0.c0 else subq_0.c0 end
            ) >=
-- 592479039
 subq_0.c7) as subq_1
where subq_1.c7 is not NULL