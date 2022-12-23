select  
  subq_0.c4 as c0, 
  subq_0.c4 as c1, 
  subq_0.c4 as c2, 
  subq_0.c8 as c3, 
  subq_0.c0 as c4, 
  (select ttt from students3)
     as c5, 
  subq_0.c6 as c6, 
  (select student_id2 from students)
     as c7, 
  nullif(case when subq_0.c0 |
-- 1622453485
 subq_0.c6 then subq_0.c1 else subq_0.c1 end
      ,
    subq_0.c8) as c8, 
  subq_0.c6 as c9, 
  subq_0.c8 as c10
from 
  (select  
        ref_2.student_id2 as c0, 
        ref_0.student_id3 as c1, 
        ref_1.student_id as c2, 
        ref_0.student_id3 as c3, 
        ref_1.student_id as c4, 
        (select xxxxxxxx from students3)
           as c5, 
        ref_2.student_id2 as c6, 
        ref_1.student_id3 as c7, 
        ref_2.student_id as c8
      from 
        students as ref_0
            inner join students as ref_1
            on (((select student_id4 from students3)
                     <
-- 1199889327
 null) 
                or ((1=1)))
          left join students as ref_2
          on (ref_1.student_id2 = ref_2.student_id )
      where ref_0.student_id3 is not NULL) as subq_0
where subq_0.c5 LIKE
-- 2058381670
 case when subq_0.c7 <
-- 1199889327
 subq_0.c5 then case when case when null >=
-- 1308221177
 subq_0.c8 then VALUES
-- 13760477
(
            subq_0.c5) else VALUES
-- 13760477
(
            subq_0.c5) end
           *
-- 329711190
 subq_0.c0 then (select ttt from students3)
         else (select ttt from students3)
         end
       else case when case when null >=
-- 1308221177
 subq_0.c8 then VALUES
-- 13760477
(
            subq_0.c5) else VALUES
-- 13760477
(
            subq_0.c5) end
           *
-- 329711190
 subq_0.c0 then (select ttt from students3)
         else (select ttt from students3)
         end
       end
    