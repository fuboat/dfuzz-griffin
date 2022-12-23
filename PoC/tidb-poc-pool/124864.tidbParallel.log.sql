select  
  subq_0.c0 as c0, 
  subq_0.c6 as c1, 
  subq_0.c7 as c2
from 
  (select  
        ref_3.student_id2 as c0, 
        ATAN
-- 1164651780
(
          ref_3.student_id,
          ref_0.student_id2) as c1, 
        LTRIM
-- 444164163
(
          ref_2.ttt) as c2, 
        ref_2.student_id4 as c3, 
        41 as c4, 
        ref_1.student_id3 as c5, 
        ref_1.student_id2 as c6, 
        ref_3.student_id2 as c7, 
        (select student_id4 from students3)
           as c8
      from 
        students as ref_0
            left join students as ref_1
            on (null <
-- 930077081
 (select ttt from students3)
                  )
          left join students3 as ref_2
            inner join students as ref_3
            on ((1<>1))
          on (ref_0.student_id AND
-- 676568365
 ref_2.ttt)
      where ref_2.xxxxxxxx =
-- 637214794
 ref_2.student_id4) as subq_0
where case when subq_0.c6 |
-- 748066247
 subq_0.c1 then coalesce(case when subq_0.c2 AND
-- 500696758
 subq_0.c5 then VALUES
-- 5452764
(
          subq_0.c1) else VALUES
-- 5452764
(
          subq_0.c1) end
        ,
      coalesce(coalesce(UUID_TO_BIN
-- 1368164599
(
            subq_0.c2,
            null),
          (select xxxxxxxx from students3)
            ),
        null)) else coalesce(case when subq_0.c2 AND
-- 500696758
 subq_0.c5 then VALUES
-- 5452764
(
          subq_0.c1) else VALUES
-- 5452764
(
          subq_0.c1) end
        ,
      coalesce(coalesce(UUID_TO_BIN
-- 1368164599
(
            subq_0.c2,
            null),
          (select xxxxxxxx from students3)
            ),
        null)) end
     |
-- 943751110
 81