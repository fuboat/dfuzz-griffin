select  
  subq_2.c0 as c0, 
  ref_0.student_id as c1, 
  ref_4.xxxxxxxx as c2, 
  subq_0.c0 as c3, 
  ref_4.student_id4 as c4, 
  ref_4.xxxxxxxx as c5
from 
  students as ref_0
      right join students3 as ref_1
        inner join students as ref_2
        on (ref_1.student_id4 = ref_2.student_id )
      on (ref_1.ttt !=
-- 359772234
 ref_1.student_id4)
    right join (select distinct 
            ref_3.ttt as c0
          from 
            students3 as ref_3
          where ref_3.student_id4 is not NULL) as subq_0
      left join students3 as ref_4
          inner join (select  
                ref_5.student_id4 as c0, 
                ref_5.student_id4 as c1, 
                ref_5.ttt as c2, 
                ref_5.student_id4 as c3, 
                48 as c4, 
                ref_5.xxxxxxxx as c5, 
                ref_5.xxxxxxxx as c6, 
                ref_5.ttt as c7, 
                ref_5.student_id4 as c8
              from 
                students3 as ref_5
              where ((ref_5.student_id4 XOR
-- 1460097567
 ref_5.student_id4) 
                  and ((1<>1))) 
                or ((1=1))) as subq_1
          on (((select student_id4 from students3)
                   is NULL) 
              or (subq_1.c6 is not NULL))
        inner join (select  
              ref_7.xxxxxxxx as c0, 
              ref_7.student_id4 as c1
            from 
              students3 as ref_6
                left join students3 as ref_7
                on (ref_7.ttt >
-- 1503075218
 ref_6.xxxxxxxx)
            where (select xxxxxxxx from students3)
                 &
-- 466805858
 ref_7.ttt) as subq_2
        on (subq_1.c6 = subq_2.c0 )
      on (subq_1.c0 &&
-- 1052646493
 18)
    on ((subq_1.c6 LIKE
-- 1543891187
 ref_4.ttt) 
        and (EXISTS (
          select  
              ref_4.xxxxxxxx as c0
            from 
              students as ref_8
            where ((1=1)) 
              and (EXISTS (
                select  
                    subq_2.c1 as c0, 
                    subq_2.c0 as c1, 
                    subq_0.c0 as c2, 
                    ref_9.student_id4 as c3
                  from 
                    students3 as ref_9
                  where ref_9.student_id4 is NULL)))))
where null >=
-- 174542394
 case when ref_2.student_id2 <
-- 1053713271
 subq_0.c0 then VALUES
-- 645214815
(
      subq_1.c0) else VALUES
-- 645214815
(
      subq_1.c0) end
    