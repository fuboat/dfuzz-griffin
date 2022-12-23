select  
  subq_1.c16 as c0, 
  subq_1.c3 as c1
from 
  (select  
        subq_0.c3 as c0, 
        subq_0.c5 as c1, 
        subq_0.c7 as c2, 
        subq_0.c0 as c3, 
        (select xxxxxxxx from students3)
           as c4, 
        subq_0.c6 as c5, 
        (select student_id2 from students)
           as c6, 
        subq_0.c1 as c7, 
        case when EXISTS (
            select  
                ref_1.xxxxxxxx as c0, 
                subq_0.c2 as c1, 
                39 as c2, 
                ref_1.xxxxxxxx as c3, 
                ref_1.ttt as c4
              from 
                students3 as ref_1
              where (1=1)) then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           as c8, 
        79 as c9, 
        (select ttt from students3)
           as c10, 
        subq_0.c2 as c11, 
        subq_0.c1 as c12, 
        case when subq_0.c6 >
-- 486730050
 subq_0.c0 then subq_0.c0 else subq_0.c0 end
           as c13, 
        coalesce(subq_0.c6,
          subq_0.c6) as c14, 
        subq_0.c7 as c15, 
        case when subq_0.c6 <=
-- 759275976
 subq_0.c6 then subq_0.c0 else subq_0.c0 end
           as c16, 
        subq_0.c3 as c17, 
        subq_0.c2 as c18, 
        subq_0.c7 as c19, 
        subq_0.c4 as c20, 
        subq_0.c4 as c21, 
        MBRCoveredBy
-- 1653959138
(
          subq_0.c6,
          subq_0.c6) as c22, 
        subq_0.c0 as c23
      from 
        (select  
              ref_0.student_id4 as c0, 
              ref_0.ttt as c1, 
              (select ttt from students3)
                 as c2, 
              ref_0.student_id4 as c3, 
              ref_0.ttt as c4, 
              ref_0.student_id4 as c5, 
              ref_0.xxxxxxxx as c6, 
              (select student_id from students)
                 as c7
            from 
              students3 as ref_0
            where ref_0.student_id4 !=
-- 1963852683
 ref_0.student_id4) as subq_0
      where subq_0.c4 |
-- 1325889295
 subq_0.c2) as subq_1
where subq_1.c13 is not NULL