select  
  nullif(subq_0.c0,
    subq_0.c0) as c0
from 
  (select  
        ref_0.student_id as c0, 
        ref_0.student_id3 as c1, 
        ref_2.ttt as c2
      from 
        students as ref_0
          left join students as ref_1
              right join students3 as ref_2
              on (ref_2.ttt >=
-- 866755776
 ref_1.student_id3)
            inner join students3 as ref_3
            on ((ref_3.xxxxxxxx <
-- 1362407396
 ref_3.xxxxxxxx) 
                and ((1=1)))
          on (ref_2.xxxxxxxx XOR
-- 433142383
 ref_3.xxxxxxxx)
      where ((1<>1)) 
        or ((((ref_0.student_id3 MOD
-- 1617305843
 ref_3.xxxxxxxx) 
              or (ref_1.student_id OR
-- 460431190
 13)) 
            and (ref_2.ttt is NULL)) 
          or ((1<>1)))) as subq_0
where subq_0.c0 XOR
-- 496424175
 case when (case when null OR
-- 111343390
 subq_0.c2 then null else null end
           AND
-- 1702750723
 subq_0.c2) 
      or (subq_0.c1 is NULL) then VALUES
-- 895747335
(
      subq_0.c2) else VALUES
-- 895747335
(
      subq_0.c2) end
    