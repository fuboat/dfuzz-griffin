select  
  subq_0.c0 as c0
from 
  (select  
        ref_2.student_id as c0, 
        ref_1.student_id as c1, 
        ref_2.student_id as c2
      from 
        students3 as ref_0
            inner join students as ref_1
            on ((1=1))
          right join students as ref_2
          on (ref_1.student_id3 = ref_2.student_id )
      where ref_0.xxxxxxxx is NULL) as subq_0
where (subq_0.c2 >
-- 726371155
 (select ttt from students3)
      ) 
  and (case when subq_0.c1 is not NULL then case when (null ||
-- 76593093
 (select xxxxxxxx from students3)
              ) 
          or (null MOD
-- 1010528946
 (select xxxxxxxx from students3)
              ) then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         else case when (null ||
-- 76593093
 (select xxxxxxxx from students3)
              ) 
          or (null MOD
-- 1010528946
 (select xxxxxxxx from students3)
              ) then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         end
       |
-- 937558955
 case when VALUES
-- 103827878
(
          subq_0.c0) MOD
-- 1665204916
 subq_0.c0 then case when subq_0.c0 is NULL then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         else case when subq_0.c0 is NULL then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         end
      )