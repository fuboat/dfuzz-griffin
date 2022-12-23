select  
  subq_1.c1 as c0
from 
  (select  
        ref_2.student_id4 as c0, 
        subq_0.c2 as c1
      from 
        (select  
                ref_1.ttt as c0, 
                ref_1.ttt as c1, 
                ref_0.student_id3 as c2
              from 
                students as ref_0
                  inner join students3 as ref_1
                  on (ref_0.student_id = ref_1.student_id4 )
              where ref_0.student_id2 is NULL) as subq_0
          left join students3 as ref_2
          on ((ref_2.student_id4 <>
-- 2025187190
 subq_0.c0) 
              or (subq_0.c0 LIKE
-- 1144522535
 ref_2.xxxxxxxx))
      where case when ((1<>1)) 
            and (ref_2.ttt |
-- 1372261796
 ref_2.student_id4) then subq_0.c0 else subq_0.c0 end
           &
-- 1585990364
 ceil
-- 593441089
(
          subq_0.c2)) as subq_1
where case when case when subq_1.c0 XOR
-- 2037770478
 VALUES
-- 1675439379
(
            subq_1.c0) then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         LIKE
-- 1329202900
 case when ((1=1)) 
          or ((select xxxxxxxx from students3)
               MOD
-- 1265204346
 (select xxxxxxxx from students3)
              ) then (select ttt from students3)
           else (select ttt from students3)
           end
         then subq_1.c0 else subq_1.c0 end
     <>
-- 2025187190
 (select ttt from students3)
    