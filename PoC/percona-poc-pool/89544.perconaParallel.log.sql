select  
  99 as c0, 
  subq_1.c9 as c1, 
  (select xxxxxxxx from students3)
     as c2, 
  nullif(subq_1.c16,
    subq_1.c13) as c3, 
  subq_1.c12 as c4
from 
  (select  
        subq_0.c3 as c0, 
        subq_0.c1 as c1, 
        subq_0.c3 as c2, 
        case when (EXISTS (
              select  
                  subq_0.c0 as c0
                from 
                  students as ref_1
                where ref_1.student_id3 <>
-- 1188054990
 ref_1.student_id3)) 
            or ((1=1)) then (select student_id3 from students)
             else (select student_id3 from students)
             end
           as c3, 
        (select xxxxxxxx from students3)
           as c4, 
        subq_0.c4 as c5, 
        subq_0.c3 as c6, 
        subq_0.c4 as c7, 
        subq_0.c2 as c8, 
        subq_0.c1 as c9, 
        subq_0.c2 as c10, 
        subq_0.c3 as c11, 
        subq_0.c2 as c12, 
        subq_0.c1 as c13, 
        subq_0.c2 as c14, 
        subq_0.c4 as c15, 
        subq_0.c3 as c16
      from 
        (select  
              (select student_id4 from students3)
                 as c0, 
              ref_0.student_id2 as c1, 
              ref_0.student_id2 as c2, 
              ref_0.student_id3 as c3, 
              86 as c4
            from 
              students as ref_0
            where (ref_0.student_id2 is not NULL) 
              and (ref_0.student_id3 <=
-- 55339813
 (select ttt from students3)
                  )) as subq_0
      where (subq_0.c0 OR
-- 1471491926
 ST_MPolyFromText
-- 1315536646
(
            null,
            subq_0.c3)) 
        or ((((EXISTS (
                select  
                    ref_2.ttt as c0, 
                    subq_0.c1 as c1
                  from 
                    students3 as ref_2
                  where (ref_2.ttt *
-- 1983912664
 ref_2.ttt) 
                    or ((1=1)))) 
              or ((select xxxxxxxx from students3)
                   &&
-- 297265269
 null)) 
            or (null <>
-- 2063481264
 (select ttt from students3)
                )) 
          or ((1=1)))) as subq_1
where (select ttt from students3)
     &
-- 1544459256
 subq_1.c15