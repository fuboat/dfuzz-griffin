select  
  subq_1.c15 as c0, 
  subq_1.c32 as c1, 
  subq_1.c7 as c2, 
  ST_LineStringFromText
-- 1071678089
(
    subq_1.c1,
    coalesce(subq_1.c31,
      subq_1.c30)) as c3, 
  subq_1.c15 as c4
from 
  (select  
        subq_0.c5 as c0, 
        subq_0.c4 as c1, 
        subq_0.c0 as c2, 
        subq_0.c1 as c3, 
        subq_0.c4 as c4, 
        subq_0.c2 as c5, 
        subq_0.c4 as c6, 
        subq_0.c2 as c7, 
        subq_0.c0 as c8, 
        subq_0.c0 as c9, 
        subq_0.c0 as c10, 
        subq_0.c1 as c11, 
        subq_0.c0 as c12, 
        subq_0.c0 as c13, 
        subq_0.c3 as c14, 
        subq_0.c2 as c15, 
        subq_0.c1 as c16, 
        subq_0.c1 as c17, 
        subq_0.c0 as c18, 
        (select xxxxxxxx from students3)
           as c19, 
        subq_0.c3 as c20, 
        subq_0.c1 as c21, 
        subq_0.c5 as c22, 
        subq_0.c5 as c23, 
        subq_0.c1 as c24, 
        case when EXISTS (
            select  
                subq_0.c1 as c0, 
                ref_2.student_id2 as c1, 
                ref_2.student_id2 as c2, 
                ref_2.student_id2 as c3
              from 
                students as ref_2
              where (1=1)) then (select student_id2 from students)
             else (select student_id2 from students)
             end
           as c25, 
        subq_0.c0 as c26, 
        subq_0.c1 as c27, 
        subq_0.c0 as c28, 
        subq_0.c4 as c29, 
        (select student_id3 from students)
           as c30, 
        99 as c31, 
        subq_0.c0 as c32, 
        subq_0.c4 as c33
      from 
        (select  
              ref_0.xxxxxxxx as c0, 
              (select ttt from students3)
                 as c1, 
              ref_0.xxxxxxxx as c2, 
              ref_0.ttt as c3, 
              ref_0.xxxxxxxx as c4, 
              ref_0.xxxxxxxx as c5
            from 
              students3 as ref_0
            where EXISTS (
              select  
                  (select student_id3 from students)
                     as c0, 
                  ref_0.xxxxxxxx as c1, 
                  ref_1.student_id4 as c2, 
                  ref_0.xxxxxxxx as c3, 
                  ref_1.ttt as c4, 
                  ref_1.xxxxxxxx as c5, 
                  ref_1.student_id4 as c6, 
                  ref_1.ttt as c7, 
                  ref_0.student_id4 as c8, 
                  ref_1.xxxxxxxx as c9
                from 
                  students3 as ref_1
                where ((1<>1)) 
                  and ((1<>1)))) as subq_0
      where subq_0.c5 OR
-- 928185729
 subq_0.c1) as subq_1
where EXISTS (
  select  
      subq_1.c0 as c0
    from 
      students3 as ref_3
    where (1<>1))