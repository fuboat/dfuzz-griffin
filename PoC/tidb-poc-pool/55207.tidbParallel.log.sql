select  
  coalesce(35,
    subq_0.c7) as c0, 
  (select student_id from students)
     as c1, 
  subq_0.c1 as c2, 
  subq_0.c6 as c3, 
  subq_0.c3 as c4
from 
  (select  
        ref_3.student_id3 as c0, 
        ref_1.student_id4 as c1, 
        ref_0.student_id as c2, 
        ref_1.student_id4 as c3, 
        case when ref_0.student_id3 is NULL then ref_2.student_id3 else ref_2.student_id3 end
           as c4, 
        ref_0.student_id3 as c5, 
        ref_0.student_id3 as c6, 
        ref_3.student_id2 as c7
      from 
        students as ref_0
          right join students3 as ref_1
              inner join students as ref_2
              on (ref_1.student_id4 = ref_2.student_id )
            left join students as ref_3
            on (ref_2.student_id = ref_3.student_id )
          on (ref_3.student_id is NULL)
      where (1=1)) as subq_0
where (subq_0.c1 >=
-- 1643088474
 nullif(case when ((select ttt from students3)
               is not NULL) 
          or ((subq_0.c6 <>
-- 604069470
 (select ttt from students3)
                ) 
            and (subq_0.c2 <>
-- 460855525
 null)) then (select ttt from students3)
           else (select ttt from students3)
           end
        ,
      LOG
-- 1714016748
(
        subq_0.c4,
        subq_0.c3))) 
  or (VALUES
-- 1648790868
(
      subq_0.c7) =
-- 338993126
 case when (select ttt from students3)
           /
-- 50575063
 null then (select ttt from students3)
         else (select ttt from students3)
         end
      )