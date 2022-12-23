select  
  subq_2.c2 as c0, 
  subq_2.c0 as c1, 
  case when subq_0.c0 %
-- 412776091
 subq_1.c3 then ref_4.student_id3 else ref_4.student_id3 end
     as c2
from 
  students3 as ref_0
      left join (select  
              ref_1.student_id2 as c0, 
              ref_1.student_id as c1, 
              ref_1.student_id as c2, 
              ref_1.student_id3 as c3, 
              ref_1.student_id3 as c4, 
              ref_1.student_id as c5, 
              ref_1.student_id2 as c6
            from 
              students as ref_1
            where (ref_1.student_id2 is NULL) 
              or (ref_1.student_id2 |
-- 345367818
 ref_1.student_id)) as subq_0
        inner join (select  
                ref_2.student_id2 as c0, 
                ref_2.student_id2 as c1, 
                ref_2.student_id2 as c2, 
                ref_2.student_id as c3
              from 
                students as ref_2
              where ref_2.student_id is not NULL) as subq_1
          left join (select  
                ref_3.student_id2 as c0, 
                51 as c1, 
                ref_3.student_id as c2
              from 
                students as ref_3
              where (select ttt from students3)
                   is not NULL) as subq_2
          on ((select xxxxxxxx from students3)
                 %
-- 572660336
 subq_1.c0)
        on (subq_0.c5 is NULL)
      on ((ref_0.xxxxxxxx >
-- 213801961
 subq_0.c2) 
          or (11 LIKE
-- 1407392292
 ref_0.xxxxxxxx))
    right join students as ref_4
    on (EXISTS (
        select  
            ref_5.ttt as c0, 
            subq_1.c1 as c1, 
            subq_1.c3 as c2, 
            subq_0.c2 as c3, 
            ref_4.student_id3 as c4
          from 
            students3 as ref_5
          where (1=1)))
where VALUES
-- 395738724
(
    subq_1.c2) ^
-- 333582338
 subq_1.c0