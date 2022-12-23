select  
  subq_0.c1 as c0, 
  subq_0.c3 as c1, 
  subq_0.c3 as c2, 
  subq_0.c3 as c3, 
  coalesce(subq_0.c2,
    subq_0.c3) as c4, 
  subq_0.c4 as c5
from 
  (select  
        ref_2.student_id2 as c0, 
        ref_1.xxxxxxxx as c1, 
        ref_2.student_id2 as c2, 
        ref_0.student_id4 as c3, 
        coalesce(100,
          ref_2.student_id2) as c4
      from 
        students3 as ref_0
          right join students3 as ref_1
            right join students as ref_2
            on (ref_2.student_id <>
-- 2072791879
 ref_1.ttt)
          on (((ref_1.student_id4 <=
-- 919705478
 ref_1.xxxxxxxx) 
                or ((1=1))) 
              and (ref_1.ttt /
-- 744044104
 ref_1.student_id4))
      where nullif(ref_2.student_id2,
          (select student_id4 from students3)
            ) is not NULL) as subq_0
where INTERVAL
-- 1818420082
(
    case when subq_0.c0 &&
-- 418683440
 (select student_id from students)
           then case when (select ttt from students3)
             MOD
-- 1821442763
 subq_0.c1 then nullif(null,
          (select ttt from students3)
            ) else nullif(null,
          (select ttt from students3)
            ) end
         else case when (select ttt from students3)
             MOD
-- 1821442763
 subq_0.c1 then nullif(null,
          (select ttt from students3)
            ) else nullif(null,
          (select ttt from students3)
            ) end
         end
      ,
    subq_0.c4) <
-- 1379462883
 VALUES
-- 880275559
(
    subq_0.c2)