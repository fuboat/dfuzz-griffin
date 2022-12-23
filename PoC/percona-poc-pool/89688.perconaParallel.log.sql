select  
  case when subq_1.c0 !=
-- 1173923080
 st_intersects
-- 2011144940
(
        subq_1.c1,
        (select xxxxxxxx from students3)
          ) then case when null <=
-- 1796003817
 case when subq_1.c3 LIKE
-- 900746219
 null then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           then subq_1.c0 else subq_1.c0 end
       else case when null <=
-- 1796003817
 case when subq_1.c3 LIKE
-- 900746219
 null then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           then subq_1.c0 else subq_1.c0 end
       end
     as c0
from 
  (select  
        subq_0.c1 as c0, 
        subq_0.c6 as c1, 
        subq_0.c1 as c2, 
        subq_0.c4 as c3, 
        ST_MLineFromWKB
-- 1482097909
(
          null,
          case when EXISTS (
              select  
                  subq_0.c2 as c0, 
                  (select student_id from students)
                     as c1
                from 
                  students as ref_1
                where subq_0.c2 &
-- 1332032131
 subq_0.c2) then (select ttt from students3)
               else (select ttt from students3)
               end
            ) as c4
      from 
        (select  
              ref_0.student_id as c0, 
              ref_0.student_id2 as c1, 
              (select xxxxxxxx from students3)
                 as c2, 
              (select student_id3 from students)
                 as c3, 
              ref_0.student_id3 as c4, 
              ref_0.student_id2 as c5, 
              ref_0.student_id as c6
            from 
              students as ref_0
            where null >
-- 95380335
 null) as subq_0
      where subq_0.c2 AND
-- 682742789
 (select ttt from students3)
          ) as subq_1
where (1=1)