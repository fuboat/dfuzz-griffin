select  
  case when (subq_0.c2 MOD
-- 142611409
 subq_0.c2) 
      and (((select xxxxxxxx from students3)
             >
-- 95737916
 (select xxxxxxxx from students3)
            ) 
        or ((1=1))) then ref_3.student_id else ref_3.student_id end
     as c0
from 
  (select  
            ref_1.student_id as c0, 
            ref_1.student_id3 as c1, 
            ref_0.ttt as c2
          from 
            students3 as ref_0
              right join students as ref_1
              on (ref_0.ttt XOR
-- 404765852
 ref_0.ttt)
          where (EXISTS (
              select  
                  ref_0.ttt as c0, 
                  ref_2.xxxxxxxx as c1
                from 
                  students3 as ref_2
                where (select xxxxxxxx from students3)
                     &
-- 376358898
 ref_2.student_id4)) 
            or ((1=1))) as subq_0
      inner join students as ref_3
      on ((select xxxxxxxx from students3)
             ||
-- 1365173136
 ref_3.student_id2)
    left join students as ref_4
    on ((select xxxxxxxx from students3)
           &
-- 376358898
 subq_0.c0)
where (((select student_id4 from students3)
         OR
-- 1431399260
 case when (ref_4.student_id2 OR
-- 1575655191
 subq_0.c2) 
          or ((subq_0.c2 <
-- 1749024605
 ref_4.student_id) 
            and ((select xxxxxxxx from students3)
                 /
-- 1316840588
 subq_0.c2)) then VALUES
-- 1355128121
(
          ref_4.student_id3) else VALUES
-- 1355128121
(
          ref_4.student_id3) end
        ) 
    and (subq_0.c2 <
-- 1749024605
 subq_0.c0)) 
  or (subq_0.c1 *
-- 1780391104
 subq_0.c0)