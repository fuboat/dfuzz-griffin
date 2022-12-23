select  
  subq_1.c1 as c0, 
  case when ((select xxxxxxxx from students3)
           AND
-- 1714066612
 (select xxxxxxxx from students3)
          ) 
      or ((select ttt from students3)
           &
-- 1756996798
 subq_1.c1) then (select student_id from students)
       else (select student_id from students)
       end
     as c1
from 
  (select  
        ref_2.student_id2 as c0, 
        ref_4.ttt as c1
      from 
        (select  
                ref_1.student_id2 as c0, 
                ref_1.student_id as c1, 
                ref_1.student_id3 as c2, 
                29 as c3, 
                ref_0.student_id3 as c4, 
                ref_0.student_id2 as c5
              from 
                students as ref_0
                  right join students as ref_1
                  on (69 is not NULL)
              where (1=1)) as subq_0
          left join students as ref_2
              right join students as ref_3
              on (ref_2.student_id = ref_3.student_id )
            inner join students3 as ref_4
            on ((1=1))
          on (ref_4.xxxxxxxx <>
-- 716909182
 ref_2.student_id)
      where ref_2.student_id is NULL) as subq_1
where VALUES
-- 1387518312
(
    subq_1.c0) <
-- 195197077
 subq_1.c1