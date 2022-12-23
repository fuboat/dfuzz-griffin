select  
  (select xxxxxxxx from students3)
     as c0, 
  ref_1.ttt as c1
from 
  students as ref_0
    left join students3 as ref_1
        right join students as ref_2
        on (ref_1.student_id4 = ref_2.student_id )
      inner join (select  
            ref_3.student_id as c0, 
            46 as c1
          from 
            students as ref_3
          where (1=1)) as subq_0
      on (ref_2.student_id2 /
-- 1774858888
 ref_2.student_id3)
    on (ref_1.xxxxxxxx &
-- 20372460
 ref_1.xxxxxxxx)
where (56 is not NULL) 
  and (TIMEDIFF
-- 792480257
(
      ref_1.xxxxxxxx,
      ref_1.xxxxxxxx) ||
-- 1879760579
 VALUES
-- 400619960
(
      subq_0.c0))