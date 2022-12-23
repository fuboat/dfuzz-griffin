select  
  subq_3.c19 as c0
from 
  (select  
          subq_0.c2 as c0, 
          subq_0.c3 as c1
        from 
          (select  
                ref_0.student_id as c0, 
                ref_0.student_id3 as c1, 
                ref_0.student_id3 as c2, 
                ref_0.student_id3 as c3
              from 
                students as ref_0
              where ref_0.student_id3 is not NULL) as subq_0
        where 56 is NULL) as subq_1
    inner join (select  
          42 as c0, 
          subq_2.c3 as c1, 
          subq_2.c1 as c2, 
          subq_2.c4 as c3, 
          subq_2.c8 as c4, 
          subq_2.c4 as c5, 
          subq_2.c2 as c6, 
          subq_2.c6 as c7, 
          subq_2.c8 as c8, 
          subq_2.c0 as c9, 
          subq_2.c1 as c10, 
          subq_2.c4 as c11, 
          subq_2.c4 as c12, 
          (select student_id3 from students)
             as c13, 
          subq_2.c8 as c14, 
          subq_2.c1 as c15, 
          subq_2.c8 as c16, 
          case when EXISTS (
              select  
                  ref_2.student_id3 as c0, 
                  ref_2.student_id3 as c1
                from 
                  students as ref_2
                where EXISTS (
                  select  
                      ref_3.student_id4 as c0
                    from 
                      students3 as ref_3
                    where subq_2.c0 <
-- 1358210462
 ref_3.xxxxxxxx)) then (select student_id2 from students)
               else (select student_id2 from students)
               end
             as c17, 
          subq_2.c0 as c18, 
          subq_2.c3 as c19, 
          subq_2.c0 as c20, 
          subq_2.c4 as c21, 
          subq_2.c5 as c22, 
          subq_2.c0 as c23, 
          subq_2.c1 as c24, 
          subq_2.c8 as c25, 
          subq_2.c4 as c26
        from 
          (select  
                (select ttt from students3)
                   as c0, 
                ref_1.student_id2 as c1, 
                ref_1.student_id2 as c2, 
                (select student_id from students)
                   as c3, 
                (select xxxxxxxx from students3)
                   as c4, 
                ref_1.student_id as c5, 
                ref_1.student_id as c6, 
                ref_1.student_id2 as c7, 
                ref_1.student_id3 as c8
              from 
                students as ref_1
              where ref_1.student_id is NULL) as subq_2
        where subq_2.c0 %
-- 731708400
 subq_2.c0) as subq_3
    on (subq_1.c0 = subq_3.c0 )
where (null !=
-- 1246799426
 subq_3.c1) 
  or (((select student_id3 from students)
         is NULL) 
    and (((((((1<>1)) 
              or (subq_3.c7 <=
-- 1665027998
 subq_3.c21)) 
            and (null >
-- 446967900
 subq_3.c9)) 
          and ((subq_3.c11 AND
-- 1353162969
 subq_3.c11) 
            or (EXISTS (
              select  
                  subq_1.c1 as c0, 
                  subq_1.c1 as c1, 
                  subq_3.c26 as c2, 
                  subq_3.c18 as c3, 
                  ref_4.xxxxxxxx as c4, 
                  subq_3.c7 as c5, 
                  ref_4.xxxxxxxx as c6, 
                  ref_4.student_id4 as c7, 
                  subq_1.c1 as c8, 
                  subq_3.c12 as c9, 
                  ref_4.xxxxxxxx as c10, 
                  82 as c11, 
                  ref_4.xxxxxxxx as c12
                from 
                  students3 as ref_4
                where (1<>1))))) 
        and (61 is not NULL)) 
      or ((1=1))))