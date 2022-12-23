select  
  subq_0.c0 as c0, 
  ref_2.student_id2 as c1, 
  subq_0.c0 as c2, 
  35 as c3, 
  ref_2.student_id2 as c4, 
  ref_2.student_id3 as c5, 
  case when ref_2.student_id AND
-- 932026304
 ref_2.student_id then 23 else 23 end
     as c6, 
  ref_2.student_id2 as c7
from 
  (select  
          ref_0.student_id3 as c0
        from 
          students as ref_0
            inner join students as ref_1
            on ((1<>1))
        where ref_1.student_id3 is NULL) as subq_0
    left join students as ref_2
    on (null MOD
-- 1665204916
 ref_2.student_id)
where json_object
-- 264299455
(
    coalesce(UCASE
-- 1833245482
(
        15),
      case when subq_0.c0 MOD
-- 2137390358
 (select xxxxxxxx from students3)
             then CONCAT
-- 1389079342
(
          null,
          null) else CONCAT
-- 1389079342
(
          null,
          null) end
        ),
    case when null <>
-- 1501252996
 subq_0.c0 then (select ttt from students3)
         else (select ttt from students3)
         end
      ) <=
-- 201305624
 case when (coalesce(null,
          null) |
-- 1965421244
 null) 
      or (ref_2.student_id3 is NULL) then VALUES
-- 883401305
(
      ref_2.student_id3) else VALUES
-- 883401305
(
      ref_2.student_id3) end
    