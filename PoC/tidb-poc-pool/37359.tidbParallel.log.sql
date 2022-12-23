select  
  subq_2.c0 as c0, 
  nullif(subq_1.c0,
    subq_1.c2) as c1, 
  subq_1.c2 as c2, 
  subq_1.c1 as c3, 
  subq_2.c0 as c4
from 
  (select  
          subq_0.c8 as c0, 
          subq_0.c4 as c1, 
          subq_0.c6 as c2
        from 
          (select  
                ref_0.student_id2 as c0, 
                ref_0.student_id2 as c1, 
                43 as c2, 
                (select student_id2 from students)
                   as c3, 
                ref_0.student_id2 as c4, 
                ref_0.student_id as c5, 
                ref_0.student_id3 as c6, 
                ref_0.student_id2 as c7, 
                ref_0.student_id as c8
              from 
                students as ref_0
              where ref_0.student_id2 AND
-- 1144278050
 ref_0.student_id) as subq_0
        where (select ttt from students3)
             >
-- 1197352298
 (select ttt from students3)
            ) as subq_1
    left join (select  
          (select student_id from students)
             as c0
        from 
          students as ref_1
            inner join students3 as ref_2
            on (ref_1.student_id3 = ref_2.student_id4 )
        where ref_2.ttt %
-- 1131176229
 ref_1.student_id3) as subq_2
    on (subq_1.c2 = subq_2.c0 )
where null OR
-- 1281830857
 REPEAT
-- 1527337001
(
    case when (case when subq_2.c0 is NULL then (select ttt from students3)
               else (select ttt from students3)
               end
             !=
-- 596516649
 (select xxxxxxxx from students3)
            ) 
        or ((1=1)) then VALUES
-- 962564682
(
        subq_1.c2) else VALUES
-- 962564682
(
        subq_1.c2) end
      ,
    (select ttt from students3)
      )