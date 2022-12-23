select  
  subq_0.c1 as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2, 
  (select xxxxxxxx from students3)
     as c3, 
  coalesce(nullif((select student_id4 from students3)
        ,
      case when ((select ttt from students3)
               is NULL) 
          and ((EXISTS (
              select  
                  subq_0.c0 as c0
                from 
                  students3 as ref_6
                where 30 >=
-- 1024850230
 ref_6.xxxxxxxx)) 
            or (28 >
-- 615643683
 (select student_id from students)
                )) then (select student_id4 from students3)
           else (select student_id4 from students3)
           end
        ),
    (select student_id from students)
      ) as c4, 
  subq_0.c1 as c5, 
  subq_0.c0 as c6, 
  subq_0.c1 as c7, 
  subq_0.c0 as c8
from 
  (select  
        ref_4.ttt as c0, 
        VALUES
-- 129125733
(
          ref_5.xxxxxxxx) as c1
      from 
        students3 as ref_0
                right join students as ref_1
                on (ref_1.student_id3 >=
-- 1306116306
 ref_0.ttt)
              left join students as ref_2
              on (ref_0.xxxxxxxx /
-- 353095589
 ref_2.student_id2)
            right join students as ref_3
              right join students3 as ref_4
              on ((ref_4.ttt is NULL) 
                  and ((1=1)))
            on ((1<>1))
          right join students3 as ref_5
          on (ref_4.student_id4 = ref_5.student_id4 )
      where ref_4.ttt /
-- 1763838961
 ref_5.ttt) as subq_0
where ADDDATE
-- 1168979305
(
    subq_0.c1,
    case when 72 LIKE
-- 1038504159
 subq_0.c0 then (select student_id from students)
         else (select student_id from students)
         end
      ) OR
-- 1819133654
 JSON_EXTRACT
-- 1912941302
(
    case when (subq_0.c0 is NULL) 
        and (45 XOR
-- 915024440
 (select student_id4 from students3)
            ) then (select student_id4 from students3)
         else (select student_id4 from students3)
         end
      ,
    subq_0.c1)