select  
  subq_0.c2 as c0, 
  subq_0.c2 as c1, 
  subq_0.c2 as c2, 
  (select student_id2 from students)
     as c3, 
  case when null &
-- 1548233367
 subq_0.c2 then subq_0.c2 else subq_0.c2 end
     as c4, 
  TIMESTAMP
-- 1066908520
(
    subq_0.c2) as c5, 
  subq_0.c2 as c6, 
  subq_0.c1 as c7, 
  subq_0.c2 as c8, 
  subq_0.c1 as c9, 
  coalesce(subq_0.c2,
    subq_0.c2) as c10, 
  subq_0.c0 as c11
from 
  (select  
        ref_0.xxxxxxxx as c0, 
        (select student_id from students)
           as c1, 
        ref_3.student_id3 as c2
      from 
        students3 as ref_0
            right join students as ref_1
              right join students3 as ref_2
              on (ref_2.xxxxxxxx =
-- 1389867269
 ref_2.xxxxxxxx)
            on (ref_2.student_id4 MOD
-- 410409117
 44)
          right join students as ref_3
                left join students3 as ref_4
                on (((1<>1)) 
                    or ((ref_4.xxxxxxxx *
-- 269441500
 ref_3.student_id2) 
                      and ((1<>1))))
              inner join students3 as ref_5
              on (ref_5.ttt &
-- 1548233367
 ref_3.student_id2)
            inner join students3 as ref_6
            on (ref_5.xxxxxxxx <=
-- 1884167637
 ref_5.ttt)
          on (ref_3.student_id3 AND
-- 235649157
 ref_0.xxxxxxxx)
      where ref_2.student_id4 is not NULL) as subq_0
where case when ((subq_0.c1 &
-- 1889947178
 (select ttt from students3)
            ) 
        and (subq_0.c0 &&
-- 1703964683
 subq_0.c0)) 
      or (subq_0.c0 *
-- 269441500
 subq_0.c2) then case when subq_0.c2 LIKE
-- 1113502215
 subq_0.c1 then VALUES
-- 1261227241
(
        subq_0.c0) else VALUES
-- 1261227241
(
        subq_0.c0) end
       else case when subq_0.c2 LIKE
-- 1113502215
 subq_0.c1 then VALUES
-- 1261227241
(
        subq_0.c0) else VALUES
-- 1261227241
(
        subq_0.c0) end
       end
     =
-- 1562402336
 3