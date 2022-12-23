select  
  case when (select student_id2 from students)
         is NULL then subq_0.c4 else subq_0.c4 end
     as c0, 
  subq_0.c1 as c1, 
  coalesce(subq_0.c0,
    subq_0.c1) as c2
from 
  (select  
        ref_2.student_id as c0, 
        ref_2.student_id as c1, 
        ref_2.student_id3 as c2, 
        ref_1.student_id as c3, 
        (select ttt from students3)
           as c4
      from 
        students3 as ref_0
            left join students as ref_1
            on (ref_1.student_id LIKE
-- 1519235462
 ref_0.ttt)
          right join students as ref_2
          on (ref_2.student_id3 is NULL)
      where ref_0.xxxxxxxx *
-- 1307347180
 ref_0.ttt) as subq_0
where ((((1=1)) 
      or (nullif(case when subq_0.c2 is NULL then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
            ,
          VALUES
-- 282222754
(
            subq_0.c1)) MOD
-- 1287483036
 case when ((((1=1)) 
                and (subq_0.c3 is NULL)) 
              and ((subq_0.c4 <>
-- 197629923
 93) 
                or ((1=1)))) 
            and (subq_0.c4 is NULL) then case when subq_0.c4 *
-- 2091115381
 subq_0.c4 then null else null end
             else case when subq_0.c4 *
-- 2091115381
 subq_0.c4 then null else null end
             end
          )) 
    and ((1<>1))) 
  or (subq_0.c4 is not NULL)