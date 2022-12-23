select  
  subq_1.c9 as c0
from 
  (select  
        subq_0.c3 as c0, 
        subq_0.c1 as c1, 
        subq_0.c2 as c2, 
        subq_0.c3 as c3, 
        subq_0.c2 as c4, 
        subq_0.c3 as c5, 
        subq_0.c2 as c6, 
        nullif(subq_0.c0,
          subq_0.c0) as c7, 
        subq_0.c0 as c8, 
        21 as c9, 
        ST_LineFromWKB
-- 208372560
(
          case when ((null MOD
-- 641207274
 null) 
                or ((1=1))) 
              or ((EXISTS (
                  select  
                      ref_1.ttt as c0, 
                      subq_0.c2 as c1, 
                      subq_0.c2 as c2, 
                      ref_1.ttt as c3, 
                      29 as c4
                    from 
                      students3 as ref_1
                    where (1<>1))) 
                or ((select ttt from students3)
                     <
-- 373722400
 (select xxxxxxxx from students3)
                    )) then (select ttt from students3)
               else (select ttt from students3)
               end
            ) as c10, 
        (select student_id4 from students3)
           as c11
      from 
        (select  
              ref_0.student_id3 as c0, 
              ref_0.student_id2 as c1, 
              (select student_id from students)
                 as c2, 
              ref_0.student_id3 as c3
            from 
              students as ref_0
            where (1=1)) as subq_0
      where (null !=
-- 1545714191
 subq_0.c2) 
        and ((select xxxxxxxx from students3)
             =
-- 1165644913
 (select ttt from students3)
            )) as subq_1
where subq_1.c6 is NULL