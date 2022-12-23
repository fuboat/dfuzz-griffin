select  
  case when subq_0.c0 <
-- 1334245468
 subq_0.c1 then subq_0.c0 else subq_0.c0 end
     as c0
from 
  (select  
        ref_2.xxxxxxxx as c0, 
        ref_0.student_id as c1, 
        ref_2.ttt as c2
      from 
        students as ref_0
            left join students as ref_1
            on (ref_0.student_id is not NULL)
          right join students3 as ref_2
          on (((1<>1)) 
              or (ref_2.xxxxxxxx <=
-- 1137768328
 ref_1.student_id))
      where case when ref_0.student_id3 >=
-- 928062726
 (select xxxxxxxx from students3)
               then ref_2.ttt else ref_2.ttt end
           =
-- 1506010422
 ref_2.ttt) as subq_0
where ((subq_0.c0 |
-- 723001971
 subq_0.c1) 
    and (subq_0.c2 >
-- 943768073
 subq_0.c0)) 
  or (VALUES
-- 2076376041
(
      subq_0.c0) *
-- 804278778
 subq_0.c1)