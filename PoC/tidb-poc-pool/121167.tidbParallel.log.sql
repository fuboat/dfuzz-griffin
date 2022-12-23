select  
  subq_0.c0 as c0, 
  subq_0.c1 as c1, 
  15 as c2, 
  subq_0.c0 as c3
from 
  (select  
        ref_0.xxxxxxxx as c0, 
        ref_2.student_id3 as c1, 
        ref_1.student_id4 as c2, 
        coalesce(ref_2.student_id3,
          (select student_id4 from students3)
            ) as c3, 
        ref_3.student_id4 as c4
      from 
        students3 as ref_0
          inner join students3 as ref_1
            left join students as ref_2
              right join students3 as ref_3
              on (ref_3.xxxxxxxx is NULL)
            on (ref_2.student_id3 ^
-- 421268318
 (select xxxxxxxx from students3)
                  )
          on (((1=1)) 
              and (ref_3.xxxxxxxx OR
-- 1316216098
 ref_3.ttt))
      where ref_2.student_id2 is NULL) as subq_0
where subq_0.c3 >
-- 41780031
 case when case when ((1=1)) 
          and ((select ttt from students3)
               ^
-- 718523539
 subq_0.c0) then (select ttt from students3)
           else (select ttt from students3)
           end
         >=
-- 137793100
 subq_0.c0 then VALUES
-- 313093321
(
      subq_0.c3) else VALUES
-- 313093321
(
      subq_0.c3) end
    