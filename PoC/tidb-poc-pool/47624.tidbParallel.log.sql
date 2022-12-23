select  
  subq_0.c1 as c0, 
  JSON_MERGE_PRESERVE
-- 1138902493
(
    coalesce((select ttt from students3)
        ,
      case when case when null <=
-- 1792534373
 null then (select ttt from students3)
               else (select ttt from students3)
               end
             *
-- 304480086
 (select ttt from students3)
             then ADDTIME
-- 128504449
(
          null,
          (select xxxxxxxx from students3)
            ) else ADDTIME
-- 128504449
(
          null,
          (select xxxxxxxx from students3)
            ) end
        ),
    98) as c1, 
  subq_0.c2 as c2, 
  subq_0.c3 as c3
from 
  (select  
        ref_1.student_id as c0, 
        (select student_id from students)
           as c1, 
        ref_1.student_id2 as c2, 
        ref_2.student_id4 as c3, 
        ref_2.xxxxxxxx as c4, 
        (select student_id3 from students)
           as c5, 
        ref_0.student_id3 as c6, 
        (select student_id4 from students3)
           as c7, 
        ref_2.xxxxxxxx as c8
      from 
        students as ref_0
            left join students as ref_1
            on (null XOR
-- 610090555
 (select xxxxxxxx from students3)
                  )
          right join students3 as ref_2
          on ((ref_2.xxxxxxxx %
-- 1575003658
 ref_2.xxxxxxxx) 
              and (ref_0.student_id3 is not NULL))
      where ref_2.student_id4 OR
-- 1896846813
 ref_2.xxxxxxxx) as subq_0
where COALESCE
-- 1709936378
(
    RIGHT
-- 388984166
(
      case when subq_0.c2 !=
-- 2098873009
 subq_0.c4 then (select ttt from students3)
           else (select ttt from students3)
           end
        ,
      subq_0.c7)) >=
-- 450905597
 case when (select ttt from students3)
         *
-- 304480086
 null then VALUES
-- 508006438
(
      subq_0.c4) else VALUES
-- 508006438
(
      subq_0.c4) end
    