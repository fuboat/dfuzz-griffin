select  
  91 as c0
from 
  (select  
          ref_0.student_id as c0, 
          ref_0.student_id as c1, 
          ref_0.student_id2 as c2, 
          ref_0.student_id3 as c3, 
          ref_0.student_id2 as c4, 
          ref_0.student_id as c5, 
          ref_0.student_id as c6, 
          ref_0.student_id3 as c7, 
          ref_0.student_id3 as c8, 
          ref_0.student_id2 as c9, 
          ref_0.student_id as c10
        from 
          students as ref_0
        where ref_0.student_id3 is NULL) as subq_0
    left join (select  
          case when (EXISTS (
                select  
                    ref_4.ttt as c0, 
                    ref_3.student_id3 as c1, 
                    ref_4.xxxxxxxx as c2, 
                    ref_3.student_id as c3, 
                    ref_2.student_id3 as c4
                  from 
                    students3 as ref_4
                  where ref_4.ttt <
-- 396048570
 ref_4.xxxxxxxx)) 
              or ((ref_2.student_id LIKE
-- 1087848999
 ref_3.student_id3) 
                and (null >=
-- 1401751969
 ref_1.xxxxxxxx)) then ref_3.student_id else ref_3.student_id end
             as c0, 
          ref_2.student_id3 as c1, 
          ref_3.student_id2 as c2, 
          ref_3.student_id2 as c3, 
          ref_2.student_id as c4, 
          ref_3.student_id3 as c5, 
          (select student_id2 from students)
             as c6, 
          case when (1=1) then (select ttt from students3)
               else (select ttt from students3)
               end
             as c7
        from 
          students3 as ref_1
            inner join students as ref_2
              inner join students as ref_3
              on ((((ref_3.student_id3 AND
-- 131723069
 null) 
                      and (ref_2.student_id is not NULL)) 
                    or (null &
-- 960264862
 ref_3.student_id2)) 
                  or (ref_3.student_id &
-- 1617368246
 (select xxxxxxxx from students3)
                      ))
            on (ref_1.student_id4 = ref_2.student_id )
        where 27 is NULL) as subq_1
    on ((EXISTS (
          select  
              ref_5.student_id2 as c0
            from 
              students as ref_5
            where 59 !=
-- 642560061
 (select ttt from students3)
                )) 
        and (subq_1.c7 ^
-- 1963871372
 subq_1.c7))
where (((select xxxxxxxx from students3)
         |
-- 1131501535
 (select xxxxxxxx from students3)
        ) 
    and (subq_1.c7 XOR
-- 1915223337
 subq_1.c7)) 
  or (case when null %
-- 1153959982
 null then null else null end
       &
-- 73090285
 nullif(case when (select student_id4 from students3)
             <
-- 922707118
 subq_1.c7 then coalesce(VALUES
-- 855209578
(
            subq_1.c2),
          (select xxxxxxxx from students3)
            ) else coalesce(VALUES
-- 855209578
(
            subq_1.c2),
          (select xxxxxxxx from students3)
            ) end
        ,
      null))