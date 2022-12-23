select  
  (select student_id4 from students3)
     as c0
from 
  (select  
        subq_0.c2 as c0, 
        (select student_id3 from students)
           as c1, 
        (select student_id3 from students)
           as c2, 
        subq_0.c9 as c3, 
        subq_0.c4 as c4, 
        subq_0.c3 as c5, 
        subq_0.c1 as c6, 
        coalesce(subq_0.c8,
          subq_0.c5) as c7, 
        (select student_id4 from students3)
           as c8, 
        (select student_id2 from students)
           as c9, 
        subq_0.c6 as c10, 
        subq_0.c3 as c11, 
        subq_0.c5 as c12, 
        subq_0.c2 as c13, 
        subq_0.c9 as c14, 
        case when EXISTS (
            select  
                ref_3.student_id3 as c0, 
                ref_3.student_id as c1, 
                (select student_id4 from students3)
                   as c2
              from 
                students as ref_3
              where null MOD
-- 2113509990
 subq_0.c0) then (select student_id2 from students)
             else (select student_id2 from students)
             end
           as c15
      from 
        (select  
              (select xxxxxxxx from students3)
                 as c0, 
              ref_1.student_id2 as c1, 
              ref_1.student_id2 as c2, 
              ref_1.student_id2 as c3, 
              ref_0.student_id2 as c4, 
              ref_1.student_id3 as c5, 
              ref_1.student_id3 as c6, 
              ref_0.student_id2 as c7, 
              ref_1.student_id as c8, 
              ref_1.student_id2 as c9
            from 
              students as ref_0
                left join students as ref_1
                on ((select student_id from students)
                       ^
-- 127271636
 ref_1.student_id)
            where EXISTS (
              select  
                  ref_1.student_id as c0, 
                  ref_2.student_id as c1
                from 
                  students as ref_2
                where (select xxxxxxxx from students3)
                     AND
-- 1286347874
 ref_2.student_id)) as subq_0
      where (EXISTS (
          select  
              subq_0.c8 as c0, 
              subq_0.c7 as c1, 
              ref_4.student_id as c2, 
              subq_0.c6 as c3, 
              subq_0.c6 as c4, 
              ref_4.student_id3 as c5, 
              ref_4.student_id2 as c6, 
              subq_0.c8 as c7
            from 
              students as ref_4
            where (subq_0.c0 /
-- 297754910
 subq_0.c7) 
              and ((select ttt from students3)
                   &
-- 1359589471
 null))) 
        and ((subq_0.c3 >=
-- 175551426
 subq_0.c1) 
          or ((((subq_0.c2 is NULL) 
                or ((subq_0.c8 is NULL) 
                  or ((1<>1)))) 
              or (subq_0.c2 >=
-- 107745558
 subq_0.c0)) 
            or ((subq_0.c3 is NULL) 
              or (((select ttt from students3)
                     XOR
-- 558785183
 subq_0.c0) 
                or (EXISTS (
                  select  
                      ref_5.student_id3 as c0, 
                      subq_0.c3 as c1
                    from 
                      students as ref_5
                    where EXISTS (
                      select  
                          subq_0.c6 as c0, 
                          ref_5.student_id3 as c1, 
                          ref_6.ttt as c2, 
                          subq_0.c5 as c3, 
                          ref_5.student_id2 as c4, 
                          subq_0.c5 as c5
                        from 
                          students3 as ref_6
                        where (select ttt from students3)
                             ||
-- 1146359155
 ref_6.ttt)))))))) as subq_1
where subq_1.c4 is NULL