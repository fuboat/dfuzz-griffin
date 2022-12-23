select  
  subq_1.c7 as c0, 
  subq_1.c10 as c1, 
  ref_0.student_id4 as c2, 
  ref_0.xxxxxxxx as c3, 
  ref_0.student_id4 as c4
from 
  students3 as ref_0
    left join (select  
          subq_0.c3 as c0, 
          subq_0.c4 as c1, 
          21 as c2, 
          subq_0.c4 as c3, 
          subq_0.c3 as c4, 
          case when EXISTS (
              select  
                  ref_2.student_id3 as c0, 
                  subq_0.c5 as c1, 
                  ref_2.student_id2 as c2
                from 
                  students as ref_2
                where (select xxxxxxxx from students3)
                     <>
-- 1322859165
 (select student_id4 from students3)
                    ) then (select student_id2 from students)
               else (select student_id2 from students)
               end
             as c5, 
          subq_0.c5 as c6, 
          subq_0.c3 as c7, 
          subq_0.c4 as c8, 
          (select xxxxxxxx from students3)
             as c9, 
          (select ttt from students3)
             as c10, 
          subq_0.c2 as c11, 
          subq_0.c2 as c12, 
          subq_0.c5 as c13
        from 
          (select  
                ref_1.student_id4 as c0, 
                ref_1.student_id4 as c1, 
                ref_1.student_id4 as c2, 
                ref_1.student_id4 as c3, 
                ref_1.student_id4 as c4, 
                (select student_id3 from students)
                   as c5
              from 
                students3 as ref_1
              where ref_1.ttt <=
-- 1529734475
 ref_1.student_id4) as subq_0
        where subq_0.c1 AND
-- 379821665
 case when (EXISTS (
                select  
                    ref_3.student_id3 as c0, 
                    ref_3.student_id as c1, 
                    subq_0.c5 as c2, 
                    ref_3.student_id3 as c3, 
                    ref_3.student_id3 as c4, 
                    ref_3.student_id as c5, 
                    87 as c6, 
                    subq_0.c3 as c7, 
                    ref_3.student_id2 as c8, 
                    ref_3.student_id as c9
                  from 
                    students as ref_3
                  where (1=1))) 
              and ((1=1)) then (select ttt from students3)
               else (select ttt from students3)
               end
            ) as subq_1
    on (subq_1.c3 is not NULL)
where (((((1=1)) 
        and ((1=1))) 
      or (null %
-- 650311709
 ST_NumInteriorRing
-- 1313886628
(
          (select student_id from students)
            ))) 
    or (subq_1.c13 AND
-- 341104293
 case when ref_0.ttt &&
-- 716259543
 subq_1.c9 then subq_1.c11 else subq_1.c11 end
        )) 
  or ((subq_1.c3 is NULL) 
    or ((subq_1.c4 AND
-- 1142209334
 subq_1.c9) 
      or ((EXISTS (
          select  
              ref_0.student_id4 as c0, 
              ref_4.student_id2 as c1, 
              ref_0.xxxxxxxx as c2, 
              ref_4.student_id3 as c3
            from 
              students as ref_4
            where (subq_1.c13 |
-- 1960422746
 subq_1.c10) 
              or (subq_1.c1 |
-- 1960422746
 ref_0.ttt))) 
        and (subq_1.c12 !=
-- 1177223647
 subq_1.c10))))