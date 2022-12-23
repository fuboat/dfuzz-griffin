select  
  subq_1.c26 as c0, 
  subq_1.c16 as c1
from 
  (select  
        subq_0.c0 as c0, 
        subq_0.c3 as c1, 
        subq_0.c5 as c2, 
        subq_0.c9 as c3, 
        subq_0.c14 as c4, 
        subq_0.c2 as c5, 
        subq_0.c10 as c6, 
        subq_0.c13 as c7, 
        subq_0.c15 as c8, 
        92 as c9, 
        subq_0.c9 as c10, 
        subq_0.c5 as c11, 
        subq_0.c14 as c12, 
        subq_0.c0 as c13, 
        coalesce(subq_0.c8,
          subq_0.c13) as c14, 
        subq_0.c12 as c15, 
        subq_0.c8 as c16, 
        subq_0.c11 as c17, 
        case when EXISTS (
            select  
                ref_1.student_id as c0
              from 
                students as ref_1
              where subq_0.c2 is NULL) then (select student_id2 from students)
             else (select student_id2 from students)
             end
           as c18, 
        subq_0.c13 as c19, 
        subq_0.c3 as c20, 
        subq_0.c10 as c21, 
        (select student_id2 from students)
           as c22, 
        subq_0.c6 as c23, 
        subq_0.c14 as c24, 
        subq_0.c10 as c25, 
        subq_0.c12 as c26
      from 
        (select  
              ref_0.student_id as c0, 
              ref_0.student_id as c1, 
              (select ttt from students3)
                 as c2, 
              ref_0.student_id3 as c3, 
              ref_0.student_id2 as c4, 
              ref_0.student_id as c5, 
              ref_0.student_id3 as c6, 
              ref_0.student_id3 as c7, 
              ref_0.student_id3 as c8, 
              ref_0.student_id3 as c9, 
              (select student_id2 from students)
                 as c10, 
              82 as c11, 
              ref_0.student_id3 as c12, 
              ref_0.student_id as c13, 
              ref_0.student_id3 as c14, 
              (select student_id from students)
                 as c15, 
              ref_0.student_id as c16
            from 
              students as ref_0
            where (select ttt from students3)
                 %
-- 167640343
 ref_0.student_id2) as subq_0
      where subq_0.c2 =
-- 349787306
 subq_0.c13) as subq_1
where 70 %
-- 1479136084
 nullif(case when (EXISTS (
          select  
              subq_1.c24 as c0, 
              subq_1.c11 as c1
            from 
              students as ref_2
            where ((1<>1)) 
              or (subq_1.c5 !=
-- 236789723
 subq_1.c5))) 
        and (subq_1.c13 =
-- 206430355
 (select xxxxxxxx from students3)
            ) then nullif(IFNULL
-- 628141174
(
          (select xxxxxxxx from students3)
            ,
          null),
        null) else nullif(IFNULL
-- 628141174
(
          (select xxxxxxxx from students3)
            ,
          null),
        null) end
      ,
    (select xxxxxxxx from students3)
      )