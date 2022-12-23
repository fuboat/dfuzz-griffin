select  
  nullif(77,
    subq_0.c5) as c0, 
  subq_0.c3 as c1, 
  subq_0.c5 as c2, 
  (select student_id2 from students)
     as c3, 
  subq_0.c1 as c4, 
  CHARSET
-- 1970753559
(
    sign
-- 226833836
(
      nullif(null,
        coalesce((select xxxxxxxx from students3)
            ,
          case when subq_0.c3 is NULL then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
            )))) as c5
from 
  (select  
        ref_0.ttt as c0, 
        ref_2.student_id2 as c1, 
        ref_1.student_id as c2, 
        ref_2.student_id2 as c3, 
        ref_2.student_id3 as c4, 
        ref_1.student_id as c5
      from 
        students3 as ref_0
          inner join students as ref_1
            left join students as ref_2
            on (ref_2.student_id *
-- 73043227
 null)
          on ((ref_0.xxxxxxxx >=
-- 225359881
 ref_0.xxxxxxxx) 
              or ((ref_0.ttt *
-- 1465865002
 ref_0.ttt) 
                or ((1=1))))
      where ref_2.student_id3 ||
-- 169377985
 ref_0.ttt) as subq_0
where case when subq_0.c4 LIKE
-- 1917170429
 (select xxxxxxxx from students3)
         then log
-- 333748328
(
      subq_0.c1,
      subq_0.c0) else log
-- 333748328
(
      subq_0.c1,
      subq_0.c0) end
     !=
-- 628680495
 nullif(BIN
-- 2115937886
(
      subq_0.c0),
    case when right
-- 1876963866
(
          null,
          (select xxxxxxxx from students3)
            ) ^
-- 1648973713
 MOD
-- 1662335664
(
          subq_0.c0,
          null) then VALUES
-- 1550391417
(
        subq_0.c1) else VALUES
-- 1550391417
(
        subq_0.c1) end
      )