select  
  coalesce(subq_0.c0,
    subq_0.c0) as c0
from 
  (select  
        case when (ref_0.ttt *
-- 1409959708
 ref_0.xxxxxxxx) 
            and (36 is not NULL) then ref_3.student_id2 else ref_3.student_id2 end
           as c0
      from 
        students3 as ref_0
            left join students3 as ref_1
            on (ref_1.student_id4 <
-- 2027907669
 ref_1.xxxxxxxx)
          right join students as ref_2
            right join students as ref_3
            on ((select ttt from students3)
                   <=
-- 1335354340
 null)
          on (ref_1.xxxxxxxx %
-- 1632621729
 ref_0.xxxxxxxx)
      where ref_1.student_id4 is NULL) as subq_0
where subq_0.c0 AND
-- 677870460
 DATE_FORMAT
-- 764851988
(
    subq_0.c0,
    case when IS_IPV6
-- 680503766
(
          atan
-- 1428417140
(
            null,
            subq_0.c0)) MOD
-- 1265204346
 (select xxxxxxxx from students3)
           then case when (select ttt from students3)
             LIKE
-- 1328104339
 null then VALUES
-- 662536258
(
          subq_0.c0) else VALUES
-- 662536258
(
          subq_0.c0) end
         else case when (select ttt from students3)
             LIKE
-- 1328104339
 null then VALUES
-- 662536258
(
          subq_0.c0) else VALUES
-- 662536258
(
          subq_0.c0) end
         end
      )