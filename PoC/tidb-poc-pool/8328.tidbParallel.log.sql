select  
  subq_0.c0 as c0, 
  subq_0.c1 as c1, 
  subq_0.c0 as c2, 
  subq_0.c2 as c3, 
  subq_0.c0 as c4, 
  subq_0.c2 as c5
from 
  (select  
        ref_4.student_id2 as c0, 
        ref_1.student_id3 as c1, 
        coalesce(ref_4.student_id2,
          ref_4.student_id) as c2, 
        ref_4.student_id2 as c3
      from 
        students as ref_0
              left join students as ref_1
              on (null LIKE
-- 660231636
 ref_0.student_id)
            right join students3 as ref_2
              inner join students as ref_3
              on (null MOD
-- 329753514
 ref_2.xxxxxxxx)
            on (ref_2.ttt &
-- 291660503
 ref_2.ttt)
          left join students as ref_4
          on (ref_3.student_id2 = ref_4.student_id )
      where ref_4.student_id2 OR
-- 1913338638
 case when (1<>1) then ref_2.ttt else ref_2.ttt end
          ) as subq_0
where subq_0.c0 !=
-- 1016685695
 coalesce(case when subq_0.c0 &&
-- 184311108
 (select ttt from students3)
           then null else null end
      ,
    coalesce(VALUES
-- 503644409
(
        subq_0.c2),
      (select xxxxxxxx from students3)
        ))