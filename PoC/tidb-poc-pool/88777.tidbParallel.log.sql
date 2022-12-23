select  
  subq_0.c1 as c0, 
  case when (nullif(subq_0.c0,
          (select student_id from students)
            ) *
-- 392040420
 left
-- 1790697636
(
          subq_0.c0,
          subq_0.c0)) 
      or ((select ttt from students3)
           MOD
-- 1839218782
 subq_0.c0) then 76 else 76 end
     as c1, 
  (select student_id from students)
     as c2
from 
  (select  
        ref_2.student_id4 as c0, 
        ref_1.xxxxxxxx as c1
      from 
        students3 as ref_0
            inner join students3 as ref_1
            on (ref_0.student_id4 &&
-- 693240337
 ref_1.xxxxxxxx)
          left join students3 as ref_2
          on (ref_1.xxxxxxxx *
-- 2002614797
 (select ttt from students3)
                )
      where (ref_1.xxxxxxxx %
-- 669065093
 ref_0.ttt) 
        and (ref_0.student_id4 is not NULL)) as subq_0
where JSON_EXTRACT
-- 579286626
(
    atan
-- 1530382488
(
      subq_0.c0,
      subq_0.c1),
    subq_0.c1) *
-- 2002614797
 coalesce(LCASE
-- 247695462
(
      case when subq_0.c0 &&
-- 2093188721
 subq_0.c0 then (select ttt from students3)
           else (select ttt from students3)
           end
        ),
    LEFT
-- 1429801902
(
      VALUES
-- 1060085833
(
        subq_0.c1),
      subq_0.c0))