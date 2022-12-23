select  
  subq_1.c4 as c0
from 
  (select  
        st_polyfromtext
-- 494421784
(
          coalesce((select ttt from students3)
              ,
            (select ttt from students3)
              ),
          case when EXISTS (
              select  
                  ref_2.student_id3 as c0, 
                  ref_2.student_id as c1, 
                  ref_2.student_id3 as c2, 
                  ref_2.student_id as c3, 
                  ref_2.student_id3 as c4, 
                  ref_2.student_id2 as c5, 
                  subq_0.c1 as c6, 
                  ref_2.student_id as c7
                from 
                  students as ref_2
                where (1=1)) then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
            ) as c0, 
        subq_0.c2 as c1, 
        subq_0.c0 as c2, 
        subq_0.c2 as c3, 
        subq_0.c2 as c4, 
        subq_0.c2 as c5, 
        subq_0.c2 as c6
      from 
        (select  
              ref_1.student_id as c0, 
              (select student_id3 from students)
                 as c1, 
              ref_1.student_id as c2
            from 
              students3 as ref_0
                inner join students as ref_1
                on ((1<>1))
            where (1=1)) as subq_0
      where ((((select ttt from students3)
                 LIKE
-- 233083723
 null) 
            and ((EXISTS (
                select  
                    subq_0.c1 as c0, 
                    subq_0.c0 as c1, 
                    ref_3.student_id3 as c2, 
                    ref_3.student_id2 as c3, 
                    ref_3.student_id3 as c4, 
                    ref_3.student_id2 as c5
                  from 
                    students as ref_3
                  where null >=
-- 1363485170
 null)) 
              or (null AND
-- 108745504
 subq_0.c1))) 
          or (subq_0.c1 is not NULL)) 
        and (((select ttt from students3)
               AND
-- 1588359040
 null) 
          or ((null MOD
-- 830284060
 null) 
            and (subq_0.c1 XOR
-- 1800166389
 (select ttt from students3)
                )))) as subq_1
where (select xxxxxxxx from students3)
     !=
-- 143691644
 subq_1.c6