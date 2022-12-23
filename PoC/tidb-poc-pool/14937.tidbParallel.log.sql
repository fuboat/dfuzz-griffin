select  
  subq_0.c1 as c0
from 
  (select  
          ref_1.student_id2 as c0, 
          ref_0.student_id4 as c1
        from 
          students3 as ref_0
            inner join students as ref_1
            on (ref_1.student_id3 &
-- 456959710
 (select xxxxxxxx from students3)
                  )
        where ref_0.ttt ||
-- 1183874026
 ref_1.student_id) as subq_0
    left join (select  
          ref_2.student_id4 as c0, 
          ref_2.student_id4 as c1, 
          ref_2.student_id4 as c2
        from 
          students3 as ref_2
        where ref_2.ttt XOR
-- 617983534
 ref_2.student_id4) as subq_1
    on ((subq_1.c0 *
-- 1134550627
 case when ((subq_1.c2 is not NULL) 
                or ((1<>1))) 
              and ((subq_1.c2 is NULL) 
                and (subq_1.c0 /
-- 52165898
 (select xxxxxxxx from students3)
                    )) then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
            ) 
        and (((select ttt from students3)
               /
-- 1372914363
 (select xxxxxxxx from students3)
              ) 
          or ((select xxxxxxxx from students3)
               LIKE
-- 1031625998
 subq_0.c1)))
where coalesce((select xxxxxxxx from students3)
      ,
    NULLIF
-- 1372490061
(
      subq_1.c2,
      subq_1.c1)) !=
-- 684714733
 case when (select ttt from students3)
         OR
-- 380591486
 VALUES
-- 1774706704
(
        subq_0.c0) then coalesce(LOG2
-- 1720155633
(
        null),
      coalesce(case when (select xxxxxxxx from students3)
               |
-- 1051185046
 subq_0.c1 then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
          ,
        (select xxxxxxxx from students3)
          )) else coalesce(LOG2
-- 1720155633
(
        null),
      coalesce(case when (select xxxxxxxx from students3)
               |
-- 1051185046
 subq_0.c1 then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
          ,
        (select xxxxxxxx from students3)
          )) end
    