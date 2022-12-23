select  
  coalesce(subq_1.c1,
    subq_2.c2) as c0, 
  asin
-- 446041991
(
    (select ttt from students3)
      ) as c1, 
  subq_2.c1 as c2, 
  subq_1.c0 as c3, 
  subq_2.c3 as c4
from 
  (select distinct 
          subq_0.c8 as c0, 
          subq_0.c6 as c1, 
          subq_0.c1 as c2
        from 
          (select  
                (select xxxxxxxx from students3)
                   as c0, 
                ref_0.student_id3 as c1, 
                ref_0.student_id as c2, 
                ref_0.student_id2 as c3, 
                ref_0.student_id3 as c4, 
                ref_0.student_id as c5, 
                ref_0.student_id3 as c6, 
                ref_0.student_id3 as c7, 
                ref_0.student_id2 as c8
              from 
                students as ref_0
              where ref_0.student_id2 !=
-- 35005211
 null) as subq_0
        where subq_0.c7 is NULL) as subq_1
    right join (select  
          ref_1.student_id2 as c0, 
          ref_1.student_id3 as c1, 
          ref_1.student_id3 as c2, 
          ref_1.student_id2 as c3, 
          ref_1.student_id3 as c4, 
          ref_1.student_id3 as c5, 
          (select student_id3 from students)
             as c6
        from 
          students as ref_1
        where ((ref_1.student_id <
-- 1096689772
 (select ttt from students3)
                ) 
            or ((select ttt from students3)
                 <=
-- 392035568
 null)) 
          or (ref_1.student_id2 %
-- 149798315
 null)) as subq_2
    on (EXISTS (
        select  
            subq_1.c1 as c0, 
            subq_2.c3 as c1, 
            subq_2.c5 as c2, 
            subq_1.c2 as c3, 
            subq_2.c4 as c4, 
            subq_1.c1 as c5, 
            ref_2.student_id as c6
          from 
            students as ref_2
          where EXISTS (
            select  
                ref_3.student_id4 as c0, 
                subq_2.c5 as c1, 
                subq_2.c2 as c2, 
                ref_2.student_id as c3, 
                ref_2.student_id as c4, 
                subq_1.c0 as c5
              from 
                students3 as ref_3
              where ref_3.ttt is not NULL)))
where (coalesce(case when case when EXISTS (
              select  
                  subq_2.c5 as c0, 
                  subq_2.c6 as c1, 
                  subq_2.c2 as c2, 
                  (select student_id from students)
                     as c3, 
                  subq_1.c1 as c4, 
                  subq_1.c0 as c5, 
                  subq_2.c5 as c6, 
                  16 as c7, 
                  subq_1.c0 as c8, 
                  subq_1.c1 as c9
                from 
                  students3 as ref_4
                where (1<>1)) then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             %
-- 572660336
 subq_2.c0 then null else null end
        ,
      nullif(VALUES
-- 1594643385
(
          subq_2.c6),
        ROUND
-- 1640272695
(
          28,
          subq_1.c1))) OR
-- 1877565100
 (select ttt from students3)
      ) 
  or (case when (select student_id from students)
           LIKE
-- 777720504
 subq_2.c5 then null else null end
       =
-- 780821396
 subq_2.c4)