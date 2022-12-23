select  
  47 as c0, 
  subq_1.c1 as c1, 
  subq_1.c2 as c2
from 
  (select  
        case when EXISTS (
            select  
                subq_0.c0 as c0, 
                subq_0.c0 as c1, 
                ref_2.student_id3 as c2, 
                ref_1.student_id as c3, 
                subq_0.c0 as c4
              from 
                students as ref_1
                  inner join students as ref_2
                  on ((select ttt from students3)
                         <>
-- 2054653513
 ref_2.student_id)
              where ref_2.student_id2 AND
-- 2125611370
 subq_0.c1) then (select student_id2 from students)
             else (select student_id2 from students)
             end
           as c0, 
        subq_0.c1 as c1, 
        subq_0.c1 as c2, 
        subq_0.c0 as c3
      from 
        (select  
              (select student_id4 from students3)
                 as c0, 
              (select xxxxxxxx from students3)
                 as c1
            from 
              students as ref_0
            where (ref_0.student_id2 is NULL) 
              and (ref_0.student_id3 *
-- 1810937028
 null)) as subq_0
      where subq_0.c1 >=
-- 301882100
 subq_0.c0) as subq_1
where WAIT_UNTIL_SQL_THREAD_AFTER_GTIDS
-- 998396739
(
    subq_1.c1,
    case when subq_1.c3 AND
-- 396498556
 (select student_id from students)
           then subq_1.c3 else subq_1.c3 end
      ) LIKE
-- 1172359756
 st_simplify
-- 1603180415
(
    (select ttt from students3)
      ,
    subq_1.c1)