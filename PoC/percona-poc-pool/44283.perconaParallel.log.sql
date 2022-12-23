select  
  subq_3.c1 as c0
from 
  (select  
          subq_0.c0 as c0, 
          subq_0.c1 as c1
        from 
          (select  
                ref_1.student_id2 as c0, 
                ref_1.student_id as c1
              from 
                students3 as ref_0
                  right join students as ref_1
                  on (ref_0.ttt |
-- 1940736326
 ref_0.xxxxxxxx)
              where ((1<>1)) 
                and ((ref_0.xxxxxxxx is NULL) 
                  and (EXISTS (
                    select  
                        ref_1.student_id2 as c0, 
                        ref_0.student_id4 as c1, 
                        (select xxxxxxxx from students3)
                           as c2, 
                        ref_1.student_id as c3, 
                        ref_2.student_id4 as c4, 
                        ref_1.student_id as c5, 
                        ref_2.student_id4 as c6, 
                        86 as c7
                      from 
                        students3 as ref_2
                      where (ref_0.student_id4 /
-- 880884385
 ref_0.ttt) 
                        or (null *
-- 1587600068
 ref_0.student_id4))))) as subq_0
        where subq_0.c0 LIKE
-- 972224137
 (select xxxxxxxx from students3)
            ) as subq_1
    inner join (select  
          (select xxxxxxxx from students3)
             as c0, 
          subq_2.c3 as c1, 
          case when EXISTS (
              select  
                  (select xxxxxxxx from students3)
                     as c0, 
                  (select student_id from students)
                     as c1
                from 
                  students3 as ref_4
                where (select xxxxxxxx from students3)
                     !=
-- 1468119354
 subq_2.c2) then (select student_id4 from students3)
               else (select student_id4 from students3)
               end
             as c2, 
          subq_2.c8 as c3
        from 
          (select  
                ref_3.xxxxxxxx as c0, 
                ref_3.student_id4 as c1, 
                (select student_id3 from students)
                   as c2, 
                ref_3.ttt as c3, 
                ref_3.ttt as c4, 
                ref_3.student_id4 as c5, 
                ref_3.xxxxxxxx as c6, 
                ref_3.student_id4 as c7, 
                36 as c8, 
                ref_3.xxxxxxxx as c9
              from 
                students3 as ref_3
              where (select student_id3 from students)
                   is NULL) as subq_2
        where (null >
-- 1551489267
 subq_2.c2) 
          and (subq_2.c9 ^
-- 359897952
 subq_2.c9)) as subq_3
    on (((1=1)) 
        or (subq_1.c1 >=
-- 318628074
 subq_3.c1))
where subq_3.c0 LIKE
-- 107402616
 subq_3.c1