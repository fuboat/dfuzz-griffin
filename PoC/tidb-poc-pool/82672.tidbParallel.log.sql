select  
  case when (subq_2.c0 !=
-- 2093428923
 subq_1.c0) 
      and (((select ttt from students3)
             >
-- 78804478
 subq_0.c2) 
        or ((1=1))) then 44 else 44 end
     as c0, 
  subq_0.c3 as c1, 
  subq_0.c2 as c2, 
  subq_2.c0 as c3
from 
  (select  
          ref_0.student_id2 as c0, 
          ref_0.student_id as c1, 
          ref_0.student_id2 as c2, 
          ref_0.student_id as c3
        from 
          students as ref_0
        where (select xxxxxxxx from students3)
             |
-- 973130968
 case when (select ttt from students3)
                 !=
-- 139863078
 (select student_id from students)
                 then null else null end
            ) as subq_0
    right join (select  
            ref_1.xxxxxxxx as c0
          from 
            students3 as ref_1
              inner join students3 as ref_2
              on (null ||
-- 1516260054
 ref_1.student_id4)
          where ((1<>1)) 
            or (ref_2.ttt AND
-- 605934762
 ref_2.ttt)) as subq_1
      right join (select  
            ref_3.student_id as c0
          from 
            students as ref_3
          where ref_3.student_id is NULL) as subq_2
      on (subq_2.c0 OR
-- 1431399260
 (select student_id4 from students3)
            )
    on (subq_0.c3 = subq_2.c0 )
where (((1=1)) 
    and (AES_ENCRYPT
-- 422321869
(
        subq_2.c0,
        subq_1.c0) >=
-- 557867750
 subq_0.c1)) 
  or ((subq_0.c1 ||
-- 1614579988
 case when ((select student_id from students)
               <
-- 1117830110
 subq_1.c0) 
          and (subq_2.c0 =
-- 1906705458
 subq_1.c0) then null else null end
        ) 
    and (null *
-- 1769130908
 VALUES
-- 439322915
(
        subq_1.c0)))