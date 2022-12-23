select  
  subq_1.c1 as c0
from 
  (select  
        subq_0.c0 as c0, 
        subq_0.c0 as c1, 
        subq_0.c2 as c2, 
        subq_0.c2 as c3, 
        31 as c4, 
        st_intersects
-- 109151034
(
          (select ttt from students3)
            ,
          case when EXISTS (
              select  
                  subq_0.c2 as c0
                from 
                  students as ref_1
                where (((select xxxxxxxx from students3)
                         &&
-- 1856657930
 (select xxxxxxxx from students3)
                        ) 
                    or (ref_1.student_id3 is not NULL)) 
                  and (ref_1.student_id is NULL)) then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
            ) as c5
      from 
        (select  
              ref_0.student_id as c0, 
              ref_0.student_id3 as c1, 
              (select student_id2 from students)
                 as c2, 
              ref_0.student_id3 as c3, 
              ref_0.student_id2 as c4
            from 
              students as ref_0
            where ((ref_0.student_id3 MOD
-- 766181874
 null) 
                and (ref_0.student_id2 <>
-- 465766072
 null)) 
              or (null <=
-- 1337249948
 ref_0.student_id2)) as subq_0
      where TIMEDIFF
-- 2133146482
(
          (select ttt from students3)
            ,
          (select xxxxxxxx from students3)
            ) /
-- 1080728775
 null) as subq_1
where LEAST
-- 7588937
(
    subq_1.c1,
    case when subq_1.c1 is NULL then subq_1.c3 else subq_1.c3 end
      ) *
-- 17729638
 subq_1.c2