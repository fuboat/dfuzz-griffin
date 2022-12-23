select  
  SUBTIME
-- 32271281
(
    nullif(case when atan2
-- 1703922903
(
            subq_0.c0,
            (select xxxxxxxx from students3)
              ) |
-- 1430545304
 subq_0.c2 then null else null end
        ,
      case when EXISTS (
          select  
              subq_0.c1 as c0, 
              ref_3.xxxxxxxx as c1, 
              ref_3.student_id4 as c2, 
              ref_3.ttt as c3, 
              subq_0.c0 as c4, 
              (select student_id3 from students)
                 as c5, 
              ref_3.xxxxxxxx as c6
            from 
              students3 as ref_3
            where subq_0.c1 ||
-- 696256398
 ref_3.ttt) then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
        ),
    coalesce(null,
      coalesce(case when subq_0.c0 is NULL then (select ttt from students3)
             else (select ttt from students3)
             end
          ,
        coalesce(null,
          case when null >
-- 1563167413
 subq_0.c2 then null else null end
            )))) as c0
from 
  (select  
        ref_0.student_id as c0, 
        ref_1.student_id4 as c1, 
        case when ref_1.xxxxxxxx ||
-- 177441960
 ref_1.xxxxxxxx then ref_1.student_id4 else ref_1.student_id4 end
           as c2
      from 
        students as ref_0
          left join students3 as ref_1
          on ((1<>1))
      where (1=1)) as subq_0
where subq_0.c1 <=
-- 1921277820
 ATAN
-- 1186630680
(
    VALUES
-- 1067842604
(
      subq_0.c0))