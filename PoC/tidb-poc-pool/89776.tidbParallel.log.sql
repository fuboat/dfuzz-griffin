select  
  (select student_id3 from students)
     as c0, 
  subq_0.c0 as c1, 
  subq_0.c1 as c2, 
  (select student_id4 from students3)
     as c3
from 
  (select  
        nullif(ref_1.student_id3,
          ref_4.student_id) as c0, 
        ref_1.student_id2 as c1
      from 
        students3 as ref_0
            right join students as ref_1
              right join students3 as ref_2
                right join students as ref_3
                on (ref_3.student_id %
-- 996152581
 ref_2.ttt)
              on ((ref_2.ttt <
-- 1209330040
 ref_2.student_id4) 
                  and (ref_2.ttt AND
-- 1642880241
 ref_3.student_id2))
            on (ref_0.xxxxxxxx <=
-- 405121422
 ref_2.xxxxxxxx)
          right join students as ref_4
          on ((1=1))
      where ref_0.ttt ||
-- 1734558663
 (select ttt from students3)
          ) as subq_0
where nullif(coalesce(case when subq_0.c1 is NULL then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
        ,
      case when case when subq_0.c0 ^
-- 1223662586
 subq_0.c0 then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
             >=
-- 162491410
 (select ttt from students3)
             then case when (select xxxxxxxx from students3)
               OR
-- 777422545
 (select xxxxxxxx from students3)
               then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           else case when (select xxxxxxxx from students3)
               OR
-- 777422545
 (select xxxxxxxx from students3)
               then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           end
        ),
    ORD
-- 2000072773
(
      nullif(case when (select ttt from students3)
               ||
-- 1734558663
 null then null else null end
          ,
        (select ttt from students3)
          ))) <=
-- 405121422
 JSON_MERGE
-- 581242745
(
    VALUES
-- 508741387
(
      subq_0.c1),
    subq_0.c0)