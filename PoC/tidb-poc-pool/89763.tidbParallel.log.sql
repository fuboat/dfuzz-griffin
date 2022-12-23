select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  subq_0.c1 as c2, 
  coalesce(subq_0.c0,
    subq_0.c0) as c3, 
  subq_0.c1 as c4
from 
  (select  
        ref_3.student_id4 as c0, 
        ref_2.student_id3 as c1
      from 
        students as ref_0
              left join students as ref_1
              on (null &
-- 2091037287
 ref_1.student_id3)
            inner join students as ref_2
                inner join students3 as ref_3
                on (ref_2.student_id &
-- 1147527678
 ref_3.ttt)
              inner join students3 as ref_4
              on (ref_2.student_id2 is not NULL)
            on ((((((1=1)) 
                      or ((1<>1))) 
                    or (ref_3.xxxxxxxx is not NULL)) 
                  and (ref_3.xxxxxxxx &&
-- 970339393
 ref_1.student_id2)) 
                or (ref_4.student_id4 /
-- 823837557
 ref_4.xxxxxxxx))
          inner join students as ref_5
          on (ref_4.ttt /
-- 1240156349
 ref_4.xxxxxxxx)
      where ref_4.xxxxxxxx =
-- 1204070909
 ref_3.ttt) as subq_0
where null XOR
-- 1861426567
 YEARWEEK
-- 305044571
(
    subq_0.c0,
    case when (select ttt from students3)
           *
-- 180452320
 VALUES
-- 1384525171
(
          subq_0.c0) then subq_0.c0 else subq_0.c0 end
      )