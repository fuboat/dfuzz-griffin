select  
  subq_3.c0 as c0, 
  subq_3.c0 as c1, 
  subq_1.c5 as c2, 
  DATE_FORMAT
-- 2131058752
(
    subq_1.c4,
    null) as c3, 
  subq_1.c5 as c4, 
  subq_3.c0 as c5, 
  (select student_id4 from students3)
     as c6, 
  subq_1.c6 as c7
from 
  (select  
          subq_0.c10 as c0, 
          subq_0.c7 as c1, 
          subq_0.c26 as c2, 
          subq_0.c25 as c3, 
          subq_0.c22 as c4, 
          (select student_id2 from students)
             as c5, 
          58 as c6
        from 
          (select  
                97 as c0, 
                ref_0.student_id2 as c1, 
                ref_0.student_id2 as c2, 
                ref_0.student_id as c3, 
                ref_0.student_id2 as c4, 
                ref_0.student_id3 as c5, 
                ref_0.student_id as c6, 
                ref_0.student_id as c7, 
                ref_0.student_id2 as c8, 
                ref_0.student_id3 as c9, 
                (select student_id from students)
                   as c10, 
                ref_0.student_id2 as c11, 
                ref_0.student_id as c12, 
                ref_0.student_id as c13, 
                ref_0.student_id3 as c14, 
                ref_0.student_id3 as c15, 
                ref_0.student_id2 as c16, 
                ref_0.student_id3 as c17, 
                ref_0.student_id3 as c18, 
                ref_0.student_id as c19, 
                (select xxxxxxxx from students3)
                   as c20, 
                ref_0.student_id as c21, 
                ref_0.student_id3 as c22, 
                ref_0.student_id3 as c23, 
                2 as c24, 
                ref_0.student_id2 as c25, 
                ref_0.student_id3 as c26, 
                ref_0.student_id3 as c27
              from 
                students as ref_0
              where (select ttt from students3)
                   AND
-- 1775473788
 (select ttt from students3)
                  ) as subq_0
        where subq_0.c20 ||
-- 1646478179
 subq_0.c6) as subq_1
    right join (select  
          (select student_id from students)
             as c0
        from 
          (select  
                ref_1.ttt as c0, 
                ref_1.xxxxxxxx as c1, 
                ref_1.ttt as c2, 
                ref_1.student_id4 as c3, 
                (select student_id4 from students3)
                   as c4, 
                ref_1.ttt as c5, 
                ref_1.ttt as c6, 
                ref_1.student_id4 as c7, 
                ref_1.student_id4 as c8, 
                ref_1.ttt as c9, 
                ref_1.xxxxxxxx as c10, 
                2 as c11
              from 
                students3 as ref_1
              where ref_1.ttt AND
-- 552910253
 ref_1.xxxxxxxx) as subq_2
        where EXISTS (
          select  
              subq_2.c11 as c0, 
              subq_2.c1 as c1
            from 
              students3 as ref_2
            where subq_2.c11 >
-- 1566288819
 subq_2.c7)) as subq_3
    on ((null LIKE
-- 655495367
 subq_1.c3) 
        and (subq_1.c4 is NULL))
where case when (1=1) then case when case when (subq_1.c0 is NULL) 
            or ((select ttt from students3)
                 =
-- 476667372
 null) then VALUES
-- 1675439379
(
            subq_1.c0) else VALUES
-- 1675439379
(
            subq_1.c0) end
           >=
-- 1857962504
 case when subq_1.c3 ^
-- 1404196431
 (select ttt from students3)
               then null else null end
           then case when EXISTS (
          select  
              ref_3.ttt as c0
            from 
              students3 as ref_3
                right join students as ref_4
                on ((ref_3.xxxxxxxx |
-- 1344593499
 ref_3.ttt) 
                    and (ref_4.student_id2 OR
-- 1788014412
 ref_3.xxxxxxxx))
            where EXISTS (
              select  
                  72 as c0, 
                  subq_1.c3 as c1, 
                  ref_4.student_id2 as c2, 
                  ref_5.ttt as c3, 
                  ref_3.xxxxxxxx as c4, 
                  (select student_id2 from students)
                     as c5, 
                  subq_1.c5 as c6, 
                  ref_5.student_id4 as c7, 
                  ref_3.xxxxxxxx as c8, 
                  subq_3.c0 as c9
                from 
                  students3 as ref_5
                where (1=1))) then null else null end
         else case when EXISTS (
          select  
              ref_3.ttt as c0
            from 
              students3 as ref_3
                right join students as ref_4
                on ((ref_3.xxxxxxxx |
-- 1344593499
 ref_3.ttt) 
                    and (ref_4.student_id2 OR
-- 1788014412
 ref_3.xxxxxxxx))
            where EXISTS (
              select  
                  72 as c0, 
                  subq_1.c3 as c1, 
                  ref_4.student_id2 as c2, 
                  ref_5.ttt as c3, 
                  ref_3.xxxxxxxx as c4, 
                  (select student_id2 from students)
                     as c5, 
                  subq_1.c5 as c6, 
                  ref_5.student_id4 as c7, 
                  ref_3.xxxxxxxx as c8, 
                  subq_3.c0 as c9
                from 
                  students3 as ref_5
                where (1=1))) then null else null end
         end
       else case when case when (subq_1.c0 is NULL) 
            or ((select ttt from students3)
                 =
-- 476667372
 null) then VALUES
-- 1675439379
(
            subq_1.c0) else VALUES
-- 1675439379
(
            subq_1.c0) end
           >=
-- 1857962504
 case when subq_1.c3 ^
-- 1404196431
 (select ttt from students3)
               then null else null end
           then case when EXISTS (
          select  
              ref_3.ttt as c0
            from 
              students3 as ref_3
                right join students as ref_4
                on ((ref_3.xxxxxxxx |
-- 1344593499
 ref_3.ttt) 
                    and (ref_4.student_id2 OR
-- 1788014412
 ref_3.xxxxxxxx))
            where EXISTS (
              select  
                  72 as c0, 
                  subq_1.c3 as c1, 
                  ref_4.student_id2 as c2, 
                  ref_5.ttt as c3, 
                  ref_3.xxxxxxxx as c4, 
                  (select student_id2 from students)
                     as c5, 
                  subq_1.c5 as c6, 
                  ref_5.student_id4 as c7, 
                  ref_3.xxxxxxxx as c8, 
                  subq_3.c0 as c9
                from 
                  students3 as ref_5
                where (1=1))) then null else null end
         else case when EXISTS (
          select  
              ref_3.ttt as c0
            from 
              students3 as ref_3
                right join students as ref_4
                on ((ref_3.xxxxxxxx |
-- 1344593499
 ref_3.ttt) 
                    and (ref_4.student_id2 OR
-- 1788014412
 ref_3.xxxxxxxx))
            where EXISTS (
              select  
                  72 as c0, 
                  subq_1.c3 as c1, 
                  ref_4.student_id2 as c2, 
                  ref_5.ttt as c3, 
                  ref_3.xxxxxxxx as c4, 
                  (select student_id2 from students)
                     as c5, 
                  subq_1.c5 as c6, 
                  ref_5.student_id4 as c7, 
                  ref_3.xxxxxxxx as c8, 
                  subq_3.c0 as c9
                from 
                  students3 as ref_5
                where (1=1))) then null else null end
         end
       end
     AND
-- 1192707556
 subq_3.c0