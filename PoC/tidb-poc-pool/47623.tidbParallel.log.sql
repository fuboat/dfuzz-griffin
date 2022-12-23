select  
  subq_0.c0 as c0, 
  subq_1.c1 as c1
from 
  students as ref_0
      right join (select  
            ref_2.student_id4 as c0, 
            ref_1.student_id4 as c1
          from 
            students3 as ref_1
              inner join students3 as ref_2
              on (ref_1.xxxxxxxx &
-- 1843993368
 ref_2.ttt)
          where 43 is NULL) as subq_0
      on (ref_0.student_id OR
-- 1243439214
 case when (1<>1) then null else null end
            )
    inner join (select  
          ref_3.xxxxxxxx as c0, 
          (select student_id2 from students)
             as c1, 
          ref_3.xxxxxxxx as c2, 
          ref_3.student_id4 as c3, 
          ref_3.student_id4 as c4, 
          ref_3.xxxxxxxx as c5, 
          ref_3.student_id4 as c6
        from 
          students3 as ref_3
        where ref_3.student_id4 is not NULL) as subq_1
    on (((75 is NULL) 
          or (subq_1.c0 MOD
-- 2137390358
 subq_1.c0)) 
        or ((1<>1)))
where subq_1.c4 |
-- 786039021
 case when VALUES
-- 998171884
(
        ref_0.student_id2) %
-- 1125898167
 case when (1=1) then null else null end
         then coalesce(ORD
-- 542090057
(
        nullif(case when ref_0.student_id3 &
-- 709393584
 ref_0.student_id3 then null else null end
            ,
          (select ttt from students3)
            )),
      nullif(null,
        null)) else coalesce(ORD
-- 542090057
(
        nullif(case when ref_0.student_id3 &
-- 709393584
 ref_0.student_id3 then null else null end
            ,
          (select ttt from students3)
            )),
      nullif(null,
        null)) end
    