select  
  subq_1.c2 as c0
from 
  (select  
        ref_2.student_id as c0, 
        subq_0.c0 as c1, 
        (select ttt from students3)
           as c2, 
        ref_1.student_id2 as c3, 
        ref_1.student_id2 as c4, 
        subq_0.c0 as c5
      from 
        students as ref_0
                left join students as ref_1
                on (ref_1.student_id2 !=
-- 514127925
 ref_1.student_id2)
              left join students as ref_2
              on (ref_1.student_id = ref_2.student_id )
            inner join students3 as ref_3
            on (ref_2.student_id3 is NULL)
          left join (select  
                ref_4.student_id2 as c0, 
                ref_4.student_id as c1, 
                (select student_id3 from students)
                   as c2, 
                ref_4.student_id3 as c3, 
                ref_4.student_id as c4
              from 
                students as ref_4
              where (1<>1)) as subq_0
          on ((ref_3.xxxxxxxx <=
-- 130623136
 ref_2.student_id2) 
              or ((1=1)))
      where coalesce(ref_3.student_id4,
          subq_0.c0) is not NULL) as subq_1
where POW
-- 660993230
(
    subq_1.c5,
    case when (select xxxxxxxx from students3)
           ^
-- 23698779
 subq_1.c1 then subq_1.c2 else subq_1.c2 end
      ) >=
-- 1854703690
 CONCAT
-- 1285337757
(
    subq_1.c3,
    VALUES
-- 381562171
(
      subq_1.c2))