select  
  subq_1.c3 as c0, 
  subq_1.c2 as c1, 
  nullif(subq_1.c2,
    subq_1.c0) as c2, 
  subq_1.c0 as c3, 
  subq_1.c1 as c4, 
  subq_1.c4 as c5, 
  subq_1.c3 as c6, 
  (select ttt from students3)
     as c7, 
  subq_1.c0 as c8, 
  subq_1.c0 as c9, 
  subq_1.c2 as c10, 
  case when subq_1.c3 !=
-- 1315634022
 subq_1.c3 then subq_1.c1 else subq_1.c1 end
     as c11, 
  subq_1.c4 as c12
from 
  (select  
        subq_0.c1 as c0, 
        subq_0.c1 as c1, 
        case when (select ttt from students3)
               XOR
-- 126107205
 (select ttt from students3)
               then subq_0.c2 else subq_0.c2 end
           as c2, 
        (select xxxxxxxx from students3)
           as c3, 
        subq_0.c1 as c4
      from 
        (select  
              ref_1.student_id as c0, 
              ref_1.student_id as c1, 
              ref_1.student_id as c2
            from 
              students as ref_0
                left join students as ref_1
                on ((null |
-- 1066077375
 (select xxxxxxxx from students3)
                        ) 
                    and (ref_0.student_id2 is NULL))
            where (select xxxxxxxx from students3)
                 MOD
-- 1369602726
 ref_0.student_id2) as subq_0
      where VALUES
-- 925357509
(
          subq_0.c1) *
-- 1409959708
 subq_0.c2) as subq_1
where (1=1)