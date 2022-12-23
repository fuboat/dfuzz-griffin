select  
  subq_0.c1 as c0, 
  subq_0.c0 as c1, 
  subq_0.c1 as c2, 
  YEARWEEK
-- 321833018
(
    case when 77 >=
-- 550655978
 null then least
-- 1104514672
(
        subq_0.c1,
        subq_0.c0) else least
-- 1104514672
(
        subq_0.c1,
        subq_0.c0) end
      ) as c3, 
  subq_0.c0 as c4, 
  subq_0.c1 as c5, 
  subq_0.c0 as c6, 
  subq_0.c0 as c7, 
  subq_0.c1 as c8
from 
  (select  
        (select ttt from students3)
           as c0, 
        ref_4.student_id2 as c1
      from 
        students as ref_0
            left join students as ref_1
                right join students as ref_2
                  right join students as ref_3
                  on (ref_2.student_id3 = ref_3.student_id )
                on (null =
-- 544713275
 (select ttt from students3)
                      )
              inner join students as ref_4
              on (ref_2.student_id is NULL)
            on (ref_4.student_id <
-- 2116674016
 (select ttt from students3)
                  )
          right join students3 as ref_5
          on (ref_4.student_id2 MOD
-- 702293998
 ref_5.xxxxxxxx)
      where ref_5.ttt !=
-- 1446482228
 ref_5.xxxxxxxx) as subq_0
where subq_0.c0 &
-- 80225613
 coalesce(subq_0.c1,
    nullif((select student_id from students)
        ,
      VALUES
-- 1163652735
(
        subq_0.c0)))