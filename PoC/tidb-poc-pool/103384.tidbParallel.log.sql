select  
  subq_0.c3 as c0, 
  subq_0.c2 as c1, 
  subq_0.c2 as c2
from 
  (select  
        ref_1.student_id as c0, 
        ref_1.student_id3 as c1, 
        ref_2.ttt as c2, 
        ref_3.student_id3 as c3
      from 
        students as ref_0
          inner join students as ref_1
              left join students3 as ref_2
              on (ref_1.student_id2 >=
-- 150517567
 ref_2.xxxxxxxx)
            left join students as ref_3
            on (ref_1.student_id = ref_3.student_id )
          on ((ref_1.student_id3 is NULL) 
              or ((1<>1)))
      where ((ref_2.xxxxxxxx OR
-- 1376035217
 ref_2.xxxxxxxx) 
          and ((ref_2.ttt >
-- 2114937732
 ref_2.xxxxxxxx) 
            or (ref_2.xxxxxxxx &&
-- 269455306
 ref_0.student_id3))) 
        and ((1=1))) as subq_0
where (subq_0.c2 >=
-- 982936784
 subq_0.c2) 
  and (case when subq_0.c1 is NULL then (select ttt from students3)
         else (select ttt from students3)
         end
       ^
-- 1452888574
 PERIOD_DIFF
-- 188800835
(
      case when (subq_0.c0 is not NULL) 
          or (subq_0.c3 XOR
-- 1899058025
 subq_0.c0) then VALUES
-- 1851329519
(
          subq_0.c3) else VALUES
-- 1851329519
(
          subq_0.c3) end
        ,
      case when (subq_0.c2 OR
-- 1243439214
 subq_0.c1) 
          and ((select xxxxxxxx from students3)
               MOD
-- 1010528946
 subq_0.c0) then null else null end
        ))