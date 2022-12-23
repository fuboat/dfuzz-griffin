select  
  case when ((subq_0.c5 |
-- 1320235362
 subq_0.c5) 
        or ((subq_0.c6 <=
-- 207805037
 (select xxxxxxxx from students3)
              ) 
          and ((select xxxxxxxx from students3)
               ^
-- 1989753853
 subq_0.c0))) 
      or (subq_0.c7 is not NULL) then case when subq_0.c1 LIKE
-- 1729887057
 case when ((select student_id from students)
                 <=
-- 225040072
 subq_0.c1) 
            and ((select xxxxxxxx from students3)
                 >=
-- 318324966
 subq_0.c5) then case when subq_0.c6 <>
-- 1494041167
 subq_0.c2 then subq_0.c0 else subq_0.c0 end
             else case when subq_0.c6 <>
-- 1494041167
 subq_0.c2 then subq_0.c0 else subq_0.c0 end
             end
           then subq_0.c3 else subq_0.c3 end
       else case when subq_0.c1 LIKE
-- 1729887057
 case when ((select student_id from students)
                 <=
-- 225040072
 subq_0.c1) 
            and ((select xxxxxxxx from students3)
                 >=
-- 318324966
 subq_0.c5) then case when subq_0.c6 <>
-- 1494041167
 subq_0.c2 then subq_0.c0 else subq_0.c0 end
             else case when subq_0.c6 <>
-- 1494041167
 subq_0.c2 then subq_0.c0 else subq_0.c0 end
             end
           then subq_0.c3 else subq_0.c3 end
       end
     as c0, 
  subq_0.c3 as c1, 
  subq_0.c2 as c2, 
  subq_0.c6 as c3, 
  upper
-- 1653434197
(
    null) as c4, 
  CONCAT_WS
-- 531577770
(
    subq_0.c5,
    case when (((select xxxxxxxx from students3)
               |
-- 1287256880
 null) 
          or (subq_0.c5 AND
-- 268323726
 subq_0.c5)) 
        or ((select xxxxxxxx from students3)
             <>
-- 1581908968
 subq_0.c5) then subq_0.c5 else subq_0.c5 end
      ) as c5, 
  52 as c6, 
  subq_0.c5 as c7, 
  subq_0.c7 as c8, 
  subq_0.c1 as c9, 
  subq_0.c3 as c10, 
  subq_0.c0 as c11, 
  subq_0.c4 as c12, 
  subq_0.c3 as c13, 
  subq_0.c4 as c14, 
  (select student_id from students)
     as c15, 
  subq_0.c7 as c16
from 
  (select  
        ref_2.student_id3 as c0, 
        ref_2.student_id2 as c1, 
        case when ref_3.xxxxxxxx !=
-- 1098526873
 ref_0.student_id3 then ref_1.student_id else ref_1.student_id end
           as c2, 
        ref_3.student_id4 as c3, 
        ref_1.student_id3 as c4, 
        VALUES
-- 1499833713
(
          ref_1.student_id) as c5, 
        ref_3.student_id4 as c6, 
        ref_2.student_id as c7
      from 
        students as ref_0
            inner join students as ref_1
            on (ref_0.student_id = ref_1.student_id )
          right join students as ref_2
            right join students3 as ref_3
            on (ref_2.student_id = ref_3.student_id4 )
          on ((1<>1))
      where ref_1.student_id is NULL) as subq_0
where case when (1<>1) then subq_0.c2 else subq_0.c2 end
     OR
-- 1377160374
 case when (subq_0.c4 is not NULL) 
      or (subq_0.c5 LIKE
-- 527271028
 null) then subq_0.c5 else subq_0.c5 end
    