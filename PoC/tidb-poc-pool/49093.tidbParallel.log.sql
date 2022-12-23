select  
  subq_1.c2 as c0
from 
  (select  
        subq_0.c2 as c0, 
        subq_0.c1 as c1, 
        subq_0.c3 as c2, 
        subq_0.c3 as c3, 
        subq_0.c3 as c4, 
        subq_0.c1 as c5
      from 
        (select  
              39 as c0, 
              ref_2.student_id2 as c1, 
              ref_0.student_id as c2, 
              ref_2.student_id3 as c3, 
              ref_1.student_id4 as c4, 
              ref_1.xxxxxxxx as c5
            from 
              students as ref_0
                left join students3 as ref_1
                  inner join students as ref_2
                  on (ref_1.xxxxxxxx is NULL)
                on (ref_0.student_id = ref_1.student_id4 )
            where (ref_1.xxxxxxxx LIKE
-- 1386702172
 ref_1.xxxxxxxx) 
              or (ref_1.student_id4 is not NULL)) as subq_0
      where subq_0.c5 *
-- 810839693
 case when subq_0.c5 >
-- 38663550
 subq_0.c5 then coalesce((select ttt from students3)
              ,
            (select ttt from students3)
              ) else coalesce((select ttt from students3)
              ,
            (select ttt from students3)
              ) end
          ) as subq_1
where SEC_TO_TIME
-- 1172597847
(
    coalesce((select xxxxxxxx from students3)
        ,
      CONCAT
-- 1313652086
(
        subq_1.c0,
        TIME
-- 1051975623
(
          (select student_id from students)
            )))) =
-- 773744088
 case when subq_1.c5 /
-- 600384921
 power
-- 250994292
(
        coalesce((select ttt from students3)
            ,
          null),
        subq_1.c2) then coalesce(rtrim
-- 1918193819
(
        null),
      null) else coalesce(rtrim
-- 1918193819
(
        null),
      null) end
    