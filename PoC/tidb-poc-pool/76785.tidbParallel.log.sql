select  
  subq_2.c0 as c0, 
  subq_2.c0 as c1
from 
  (select  
            ref_1.student_id2 as c0, 
            ref_1.student_id3 as c1, 
            ref_0.student_id4 as c2, 
            ref_2.ttt as c3, 
            ref_1.student_id2 as c4, 
            ref_1.student_id3 as c5
          from 
            students3 as ref_0
              inner join students as ref_1
                inner join students3 as ref_2
                on (ref_1.student_id3 = ref_2.student_id4 )
              on ((1<>1))
          where (select xxxxxxxx from students3)
               OR
-- 842866961
 (select xxxxxxxx from students3)
              ) as subq_0
      right join (select  
            ref_3.student_id as c0, 
            ref_3.student_id2 as c1
          from 
            students as ref_3
          where (ref_3.student_id3 /
-- 114319299
 (select xxxxxxxx from students3)
                ) 
            and (null %
-- 186620169
 ref_3.student_id2)) as subq_1
      on (subq_0.c1 is not NULL)
    inner join (select  
          ref_4.student_id2 as c0
        from 
          students as ref_4
        where (select ttt from students3)
             /
-- 851723011
 ref_4.student_id2) as subq_2
    on (subq_0.c3 &
-- 1771747454
 VALUES
-- 171959493
(
          subq_1.c0))
where nullif(null,
    case when ATAN2
-- 1360504751
(
          coalesce(null,
            (select xxxxxxxx from students3)
              ),
          subq_0.c3) MOD
-- 1739909837
 subq_0.c3 then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
      ) OR
-- 842866961
 FIELD
-- 62769660
(
    null,
    right
-- 1746967332
(
      case when subq_0.c3 AND
-- 1548620925
 subq_1.c0 then null else null end
        ,
      case when (1=1) then case when (1=1) then coalesce(null,
            (select xxxxxxxx from students3)
              ) else coalesce(null,
            (select xxxxxxxx from students3)
              ) end
           else case when (1=1) then coalesce(null,
            (select xxxxxxxx from students3)
              ) else coalesce(null,
            (select xxxxxxxx from students3)
              ) end
           end
        ))