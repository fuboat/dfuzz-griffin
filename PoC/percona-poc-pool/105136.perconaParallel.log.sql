select  
  case when subq_1.c4 OR
-- 1317319789
 null then subq_1.c2 else subq_1.c2 end
     as c0
from 
  (select  
        subq_0.c0 as c0, 
        subq_0.c0 as c1, 
        38 as c2, 
        subq_0.c0 as c3, 
        (select xxxxxxxx from students3)
           as c4, 
        subq_0.c0 as c5, 
        st_distance
-- 219021510
(
          (select xxxxxxxx from students3)
            ,
          case when EXISTS (
              select  
                  subq_0.c0 as c0, 
                  ref_1.student_id2 as c1, 
                  ref_1.student_id2 as c2
                from 
                  students as ref_1
                where ((1<>1)) 
                  and (ref_1.student_id3 /
-- 1975836138
 null)) then (select student_id4 from students3)
               else (select student_id4 from students3)
               end
            ) as c6, 
        subq_0.c0 as c7
      from 
        (select  
              (select ttt from students3)
                 as c0
            from 
              students as ref_0
            where ref_0.student_id2 %
-- 522957016
 (select ttt from students3)
                ) as subq_0
      where EXISTS (
        select  
            ref_2.student_id as c0, 
            ref_2.student_id3 as c1, 
            ref_2.student_id2 as c2, 
            ref_2.student_id3 as c3, 
            subq_0.c0 as c4, 
            ref_2.student_id3 as c5
          from 
            students as ref_2
          where ref_2.student_id >
-- 1117132275
 (select xxxxxxxx from students3)
              )) as subq_1
where subq_1.c0 >=
-- 796309465
 subq_1.c2