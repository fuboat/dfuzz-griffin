select  
  subq_0.c2 as c0, 
  (select student_id4 from students3)
     as c1, 
  subq_0.c2 as c2, 
  case when ((EXISTS (
          select  
              subq_0.c1 as c0, 
              ref_6.student_id as c1
            from 
              students as ref_6
            where EXISTS (
              select  
                  ref_7.ttt as c0, 
                  ref_6.student_id3 as c1
                from 
                  students3 as ref_7
                where (1=1)))) 
        and (subq_0.c0 ||
-- 1725138377
 (select xxxxxxxx from students3)
            )) 
      and (((1<>1)) 
        or (subq_0.c1 =
-- 382697713
 subq_0.c2)) then subq_0.c2 else subq_0.c2 end
     as c3
from 
  (select  
        (select student_id from students)
           as c0, 
        ref_1.ttt as c1, 
        (select student_id4 from students3)
           as c2
      from 
        students as ref_0
            inner join students3 as ref_1
              left join students as ref_2
              on ((EXISTS (
                    select  
                        ref_2.student_id3 as c0
                      from 
                        students3 as ref_3
                      where EXISTS (
                        select  
                            ref_3.xxxxxxxx as c0, 
                            ref_1.ttt as c1, 
                            (select student_id4 from students3)
                               as c2, 
                            (select student_id4 from students3)
                               as c3
                          from 
                            students as ref_4
                          where (1<>1)))) 
                  or ((1<>1)))
            on (ref_0.student_id = ref_2.student_id )
          right join students3 as ref_5
          on (ref_1.ttt <>
-- 1776808933
 ref_1.ttt)
      where ref_5.xxxxxxxx is NULL) as subq_0
where case when subq_0.c1 is NULL then VALUES
-- 6555366
(
      subq_0.c1) else VALUES
-- 6555366
(
      subq_0.c1) end
     MOD
-- 1265204346
 subq_0.c0