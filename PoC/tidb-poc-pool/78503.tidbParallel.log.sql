select  
  subq_0.c0 as c0, 
  subq_0.c3 as c1, 
  subq_0.c3 as c2, 
  subq_0.c3 as c3, 
  case when coalesce(null,
        null) AND
-- 1420219014
 subq_0.c3 then subq_0.c4 else subq_0.c4 end
     as c4
from 
  (select  
        ref_0.student_id as c0, 
        62 as c1, 
        ref_0.student_id as c2, 
        ref_2.xxxxxxxx as c3, 
        6 as c4
      from 
        students as ref_0
          right join students as ref_1
            inner join students3 as ref_2
            on (ref_1.student_id = ref_2.student_id4 )
          on (ref_0.student_id3 = ref_2.student_id4 )
      where ref_1.student_id3 is NULL) as subq_0
where (subq_0.c1 <=
-- 395213736
 case when (select xxxxxxxx from students3)
           <
-- 1167059054
 subq_0.c4 then VALUES
-- 605626532
(
        subq_0.c2) else VALUES
-- 605626532
(
        subq_0.c2) end
      ) 
  or ((case when (select student_id4 from students3)
             MOD
-- 1025609941
 subq_0.c0 then case when subq_0.c0 /
-- 431211697
 subq_0.c3 then case when 37 is not NULL then (select ttt from students3)
               else (select ttt from students3)
               end
             else case when 37 is not NULL then (select ttt from students3)
               else (select ttt from students3)
               end
             end
           else case when subq_0.c0 /
-- 431211697
 subq_0.c3 then case when 37 is not NULL then (select ttt from students3)
               else (select ttt from students3)
               end
             else case when 37 is not NULL then (select ttt from students3)
               else (select ttt from students3)
               end
             end
           end
         XOR
-- 22438616
 (select ttt from students3)
        ) 
    and (subq_0.c3 <>
-- 1245847382
 58))