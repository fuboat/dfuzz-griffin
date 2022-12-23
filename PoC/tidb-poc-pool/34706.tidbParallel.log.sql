select  
  ref_0.ttt as c0, 
  json_object
-- 406605987
(
    nullif(ref_0.student_id4,
      nullif(13,
        subq_0.c0)),
    ref_0.student_id4) as c1, 
  subq_0.c1 as c2, 
  case when (1=1) then subq_0.c0 else subq_0.c0 end
     as c3, 
  25 as c4, 
  subq_0.c0 as c5, 
  ref_0.ttt as c6, 
  subq_0.c0 as c7, 
  subq_0.c2 as c8
from 
  students3 as ref_0
    left join (select  
          ref_1.student_id4 as c0, 
          ref_1.ttt as c1, 
          ref_1.ttt as c2
        from 
          students3 as ref_1
        where ((1=1)) 
          and (ref_1.student_id4 |
-- 2032894977
 ref_1.student_id4)) as subq_0
    on ((ref_0.xxxxxxxx is not NULL) 
        or (ref_0.xxxxxxxx ||
-- 1909850543
 ref_0.ttt))
where subq_0.c1 /
-- 1244316437
 VALUES
-- 336428585
(
    subq_0.c0)