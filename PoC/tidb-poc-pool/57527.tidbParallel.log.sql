select  
  subq_0.c2 as c0, 
  case when subq_0.c3 is not NULL then 38 else 38 end
     as c1, 
  subq_0.c1 as c2, 
  subq_0.c0 as c3, 
  subq_0.c2 as c4, 
  subq_0.c2 as c5
from 
  (select  
        ref_1.student_id4 as c0, 
        nullif((select student_id from students)
            ,
          (select student_id from students)
            ) as c1, 
        ref_3.ttt as c2, 
        ref_2.student_id2 as c3
      from 
        students3 as ref_0
            right join students3 as ref_1
              right join students as ref_2
              on (ref_1.student_id4 = ref_2.student_id )
            on (((ref_1.student_id4 =
-- 455780329
 null) 
                  or (ref_0.ttt /
-- 544840575
 ref_0.xxxxxxxx)) 
                and (ref_0.xxxxxxxx MOD
-- 822335302
 ref_0.xxxxxxxx))
          inner join students3 as ref_3
          on ((ref_3.student_id4 MOD
-- 44495950
 ref_1.ttt) 
              and ((ref_1.xxxxxxxx &&
-- 1544459256
 ref_3.xxxxxxxx) 
                and ((ref_2.student_id2 AND
-- 1484375282
 (select student_id from students)
                      ) 
                  or (ref_3.ttt ^
-- 1141010563
 ref_3.student_id4))))
      where ref_1.student_id4 is NULL) as subq_0
where (case when (subq_0.c3 >
-- 638055389
 subq_0.c2) 
        or (subq_0.c3 is not NULL) then null else null end
       |
-- 356529569
 BIT_COUNT
-- 1020091484
(
      ADDTIME
-- 2105168386
(
        subq_0.c2,
        subq_0.c2))) 
  or (null OR
-- 2058381670
 case when (select xxxxxxxx from students3)
           /
-- 1196986752
 subq_0.c2 then VALUES
-- 352660121
(
        subq_0.c2) else VALUES
-- 352660121
(
        subq_0.c2) end
      )