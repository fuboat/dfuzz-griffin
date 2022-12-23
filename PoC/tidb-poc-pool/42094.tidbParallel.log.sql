select  
  subq_0.c0 as c0, 
  9 as c1, 
  case when (subq_0.c0 is not NULL) 
      or ((EXISTS (
          select  
              ref_4.xxxxxxxx as c0, 
              ref_4.xxxxxxxx as c1
            from 
              students as ref_2
                  inner join students3 as ref_3
                  on ((select ttt from students3)
                         >
-- 2114937732
 null)
                left join students3 as ref_4
                on ((ref_3.ttt =
-- 697517721
 ref_4.student_id4) 
                    and ((select student_id from students)
                         is not NULL))
            where ref_3.student_id4 XOR
-- 1899058025
 ref_2.student_id)) 
        and (null |
-- 2032894977
 case when ((null >
-- 452867621
 null) 
                and (((select ttt from students3)
                       ||
-- 431530126
 subq_0.c0) 
                  and (null /
-- 1432114613
 (select ttt from students3)
                      ))) 
              or ((select ttt from students3)
                   <>
-- 824272813
 subq_0.c0) then null else null end
            )) then subq_0.c0 else subq_0.c0 end
     as c2, 
  subq_0.c0 as c3
from 
  (select  
        ref_0.student_id4 as c0
      from 
        students3 as ref_0
          right join students3 as ref_1
          on (ref_0.xxxxxxxx <=
-- 2113903881
 ref_1.student_id4)
      where (1=1)) as subq_0
where (select ttt from students3)
     XOR
-- 1930772757
 case when (subq_0.c0 is NULL) 
      or (subq_0.c0 /
-- 2103318776
 (select xxxxxxxx from students3)
          ) then VALUES
-- 146266066
(
      subq_0.c0) else VALUES
-- 146266066
(
      subq_0.c0) end
    