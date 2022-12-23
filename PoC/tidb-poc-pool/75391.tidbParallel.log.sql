select  
  EXP
-- 1853101996
(
    subq_0.c1) as c0, 
  (select xxxxxxxx from students3)
     as c1, 
  subq_0.c0 as c2, 
  subq_0.c0 as c3, 
  subq_0.c0 as c4
from 
  (select  
        (select student_id from students)
           as c0, 
        ref_5.student_id as c1
      from 
        students as ref_0
            left join students as ref_1
              inner join students3 as ref_2
              on ((1=1))
            on (ref_1.student_id3 XOR
-- 1025533459
 23)
          inner join students3 as ref_3
            left join students as ref_4
                right join students as ref_5
                on ((select ttt from students3)
                       &&
-- 1194953865
 (select xxxxxxxx from students3)
                      )
              left join students as ref_6
              on (ref_4.student_id3 = ref_6.student_id )
            on (((1<>1)) 
                and (ref_4.student_id !=
-- 35005211
 ref_3.xxxxxxxx))
          on (null XOR
-- 2045826607
 null)
      where (1=1)) as subq_0
where case when ((subq_0.c1 !=
-- 1365180540
 subq_0.c1) 
        and ((select xxxxxxxx from students3)
             *
-- 269441500
 (select ttt from students3)
            )) 
      or ((1<>1)) then atan2
-- 1273972404
(
      coalesce((select xxxxxxxx from students3)
          ,
        (select xxxxxxxx from students3)
          ),
      coalesce(coalesce(null,
          (select ttt from students3)
            ),
        case when (subq_0.c1 >=
-- 1908518808
 (select ttt from students3)
                ) 
            and ((select xxxxxxxx from students3)
                 <>
-- 1469262009
 subq_0.c1) then (select ttt from students3)
             else (select ttt from students3)
             end
          )) else atan2
-- 1273972404
(
      coalesce((select xxxxxxxx from students3)
          ,
        (select xxxxxxxx from students3)
          ),
      coalesce(coalesce(null,
          (select ttt from students3)
            ),
        case when (subq_0.c1 >=
-- 1908518808
 (select ttt from students3)
                ) 
            and ((select xxxxxxxx from students3)
                 <>
-- 1469262009
 subq_0.c1) then (select ttt from students3)
             else (select ttt from students3)
             end
          )) end
     OR
-- 1156541312
 TIME_FORMAT
-- 1922932288
(
    case when null OR
-- 37487770
 null then VALUES
-- 588965557
(
        subq_0.c0) else VALUES
-- 588965557
(
        subq_0.c0) end
      ,
    null)