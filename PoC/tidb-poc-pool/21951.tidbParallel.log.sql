select  
  case when case when (select xxxxxxxx from students3)
             AND
-- 486083200
 null then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
         <>
-- 2123472891
 subq_0.c0 then subq_0.c1 else subq_0.c1 end
     as c0, 
  subq_0.c0 as c1, 
  subq_0.c2 as c2, 
  subq_0.c2 as c3
from 
  (select  
        ref_1.ttt as c0, 
        ref_0.student_id2 as c1, 
        ref_3.student_id2 as c2, 
        ref_3.student_id2 as c3
      from 
        students as ref_0
            right join students3 as ref_1
              inner join students as ref_2
              on ((select student_id4 from students3)
                     is not NULL)
            on (ref_0.student_id = ref_2.student_id )
          left join students as ref_3
            right join students as ref_4
            on (ref_3.student_id = ref_4.student_id )
          on (ref_1.ttt <>
-- 1906669942
 ref_1.ttt)
      where (28 |
-- 566211289
 ref_1.ttt) 
        or (ref_1.xxxxxxxx is NULL)) as subq_0
where (subq_0.c3 !=
-- 1527153958
 UNCOMPRESSED_LENGTH
-- 798553982
(
      null)) 
  or (null %
-- 2098873009
 VALUES
-- 432200229
(
      subq_0.c3))