select  
  subq_1.c1 as c0, 
  coalesce(subq_1.c2,
    subq_0.c0) as c1, 
  subq_0.c1 as c2, 
  subq_1.c0 as c3, 
  subq_1.c2 as c4, 
  subq_0.c3 as c5, 
  compress
-- 1677124857
(
    subq_0.c3) as c6, 
  subq_1.c2 as c7, 
  subq_1.c3 as c8, 
  YEARWEEK
-- 1209432284
(
    subq_1.c2,
    subq_1.c2) as c9, 
  subq_0.c2 as c10, 
  subq_1.c0 as c11
from 
  (select  
          ref_1.student_id as c0, 
          ref_1.student_id as c1, 
          ref_1.student_id3 as c2, 
          ref_0.xxxxxxxx as c3, 
          ref_0.xxxxxxxx as c4, 
          (select student_id3 from students)
             as c5, 
          ref_1.student_id2 as c6
        from 
          students3 as ref_0
            right join students as ref_1
            on (((select student_id from students)
                     LIKE
-- 1029979867
 (select student_id4 from students3)
                    ) 
                and (94 is not NULL))
        where (ref_0.student_id4 is not NULL) 
          or ((ref_1.student_id %
-- 241882304
 11) 
            and (((1=1)) 
              and ((1=1))))) as subq_0
    left join (select  
          ref_2.student_id3 as c0, 
          ref_2.student_id3 as c1, 
          ref_2.student_id3 as c2, 
          ref_2.student_id as c3, 
          ref_2.student_id2 as c4
        from 
          students as ref_2
        where ref_2.student_id3 &
-- 915136302
 (select xxxxxxxx from students3)
            ) as subq_1
    on ((select ttt from students3)
           <
-- 1962234269
 JSON_QUOTE
-- 1014996731
(
          subq_0.c4))
where (case when case when (subq_1.c1 is NULL) 
            or (EXISTS (
              select  
                  ref_3.student_id2 as c0, 
                  subq_1.c2 as c1, 
                  subq_0.c4 as c2, 
                  subq_1.c2 as c3, 
                  ref_3.student_id as c4, 
                  subq_0.c3 as c5, 
                  ref_3.student_id as c6, 
                  48 as c7, 
                  subq_0.c0 as c8, 
                  subq_0.c5 as c9, 
                  (select student_id3 from students)
                     as c10, 
                  subq_1.c2 as c11, 
                  ref_3.student_id2 as c12, 
                  subq_1.c1 as c13, 
                  subq_1.c0 as c14, 
                  (select student_id3 from students)
                     as c15, 
                  subq_1.c4 as c16, 
                  ref_3.student_id2 as c17
                from 
                  students as ref_3
                where (1=1))) then null else null end
           LIKE
-- 335530814
 case when ((select ttt from students3)
                 =
-- 388226702
 subq_0.c4) 
            or (subq_0.c4 MOD
-- 963155046
 (select ttt from students3)
                ) then subq_1.c1 else subq_1.c1 end
           then null else null end
       &&
-- 1683650335
 subq_0.c3) 
  or (VALUES
-- 150872885
(
      subq_0.c3) <
-- 956399287
 subq_1.c3)