select  
  subq_0.c5 as c0, 
  subq_0.c5 as c1, 
  subq_0.c2 as c2, 
  nullif(subq_0.c4,
    subq_0.c2) as c3, 
  subq_0.c1 as c4, 
  subq_0.c5 as c5, 
  subq_0.c4 as c6, 
  subq_0.c1 as c7, 
  subq_0.c2 as c8, 
  subq_0.c1 as c9
from 
  (select  
        ref_3.student_id2 as c0, 
        ref_1.student_id2 as c1, 
        ref_2.student_id3 as c2, 
        ref_1.student_id as c3, 
        ref_1.student_id2 as c4, 
        30 as c5
      from 
        students as ref_0
            inner join students as ref_1
            on (null &
-- 1334780044
 (select ttt from students3)
                  )
          inner join students as ref_2
            right join students as ref_3
            on (71 %
-- 974623856
 null)
          on ((ref_0.student_id >
-- 2043228135
 ref_3.student_id) 
              or ((null ||
-- 961018495
 ref_0.student_id3) 
                and (ref_3.student_id3 is not NULL)))
      where ref_3.student_id2 !=
-- 2023896073
 (select ttt from students3)
          ) as subq_0
where YEARWEEK
-- 1274239761
(
    case when null %
-- 1431628572
 subq_0.c5 then case when (select xxxxxxxx from students3)
             =
-- 944614558
 (select ttt from students3)
             then null else null end
         else case when (select xxxxxxxx from students3)
             =
-- 944614558
 (select ttt from students3)
             then null else null end
         end
      ,
    (select ttt from students3)
      ) ^
-- 842743480
 case when null <=
-- 801621133
 case when subq_0.c1 MOD
-- 343443539
 (select xxxxxxxx from students3)
             then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         then case when JSON_MERGE
-- 961501225
(
          VALUES
-- 1140099338
(
            subq_0.c1),
          null) >=
-- 400721643
 subq_0.c4 then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
       else case when JSON_MERGE
-- 961501225
(
          VALUES
-- 1140099338
(
            subq_0.c1),
          null) >=
-- 400721643
 subq_0.c4 then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
       end
    