select  
  subq_0.c0 as c0, 
  case when (1<>1) then subq_0.c0 else subq_0.c0 end
     as c1
from 
  (select  
        ref_2.student_id3 as c0, 
        ref_1.student_id as c1
      from 
        students3 as ref_0
            left join students as ref_1
            on (ref_1.student_id2 is NULL)
          right join students as ref_2
          on (ref_1.student_id3 is NULL)
      where ref_0.xxxxxxxx >
-- 201690613
 (select xxxxxxxx from students3)
          ) as subq_0
where (coalesce(null,
      VALUES
-- 588965557
(
        subq_0.c0)) <>
-- 1472713773
 case when subq_0.c1 OR
-- 885799631
 coalesce((select ttt from students3)
            ,
          null) then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
      ) 
  or ((subq_0.c0 XOR
-- 2045826607
 json_valid
-- 337554739
(
        subq_0.c1)) 
    or (((1<>1)) 
      or ((select xxxxxxxx from students3)
           <
-- 654887343
 (select xxxxxxxx from students3)
          )))