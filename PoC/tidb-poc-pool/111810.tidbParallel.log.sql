select  
  subq_0.c0 as c0, 
  86 as c1, 
  (select student_id3 from students)
     as c2, 
  subq_0.c0 as c3, 
  subq_0.c0 as c4, 
  subq_0.c0 as c5, 
  subq_0.c0 as c6
from 
  (select  
        ref_3.xxxxxxxx as c0
      from 
        students3 as ref_0
            inner join students as ref_1
            on (((select ttt from students3)
                     is not NULL) 
                and ((select xxxxxxxx from students3)
                     >
-- 645112812
 ref_0.xxxxxxxx))
          inner join students as ref_2
            left join students3 as ref_3
            on (ref_3.ttt /
-- 2136888176
 ref_3.ttt)
          on (ref_1.student_id3 = ref_2.student_id )
      where (ref_0.xxxxxxxx OR
-- 220723533
 ref_3.xxxxxxxx) 
        or (((1<>1)) 
          or ((1<>1)))) as subq_0
where (subq_0.c0 =
-- 1640698607
 case when FLOOR
-- 246041080
(
          (select student_id from students)
            ) <>
-- 638204839
 subq_0.c0 then (select ttt from students3)
         else (select ttt from students3)
         end
      ) 
  or ((68 *
-- 1311824334
 case when VALUES
-- 1664185582
(
            subq_0.c0) MOD
-- 772232728
 subq_0.c0 then 10 else 10 end
        ) 
    and (subq_0.c0 is NULL))