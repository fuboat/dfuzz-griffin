select  
  subq_0.c0 as c0, 
  subq_1.c1 as c1, 
  (select student_id2 from students)
     as c2, 
  subq_0.c0 as c3
from 
  (select  
          ref_0.ttt as c0
        from 
          students3 as ref_0
        where (1<>1)) as subq_0
    left join (select  
          ref_4.student_id4 as c0, 
          ref_5.student_id3 as c1
        from 
          students as ref_1
                  inner join students3 as ref_2
                  on (ref_1.student_id3 is not NULL)
                inner join students as ref_3
                on ((ref_2.xxxxxxxx |
-- 722480751
 ref_2.student_id4) 
                    or ((select xxxxxxxx from students3)
                         <>
-- 1406067367
 (select student_id4 from students3)
                        ))
              right join students3 as ref_4
                inner join students as ref_5
                on (ref_5.student_id2 is NULL)
              on (ref_1.student_id2 OR
-- 433142383
 ref_2.xxxxxxxx)
            right join students3 as ref_6
              inner join students3 as ref_7
              on (ref_6.student_id4 = ref_7.student_id4 )
            on (ref_1.student_id OR
-- 38267737
 ref_2.ttt)
        where ref_5.student_id is NULL) as subq_1
    on (subq_1.c0 &
-- 1284218236
 null)
where (case when subq_0.c0 /
-- 770477853
 subq_0.c0 then NULLIF
-- 1752032933
(
        subq_0.c0,
        subq_1.c1) else NULLIF
-- 1752032933
(
        subq_0.c0,
        subq_1.c1) end
       *
-- 556202568
 coalesce(coalesce(VALUES
-- 1961205062
(
          subq_0.c0),
        (select xxxxxxxx from students3)
          ),
      nullif(atan2
-- 307752255
(
          subq_1.c0,
          subq_1.c0),
        (select xxxxxxxx from students3)
          ))) 
  and (subq_1.c0 <>
-- 1927473819
 subq_1.c1)