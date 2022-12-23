select  
  (select student_id2 from students)
     as c0
from 
  (select  
        ref_0.xxxxxxxx as c0
      from 
        students3 as ref_0
            right join students3 as ref_1
            on (ref_1.xxxxxxxx &
-- 1984210012
 ref_0.student_id4)
          inner join students3 as ref_2
              left join students3 as ref_3
              on ((1<>1))
            inner join students as ref_4
              left join students as ref_5
              on (((select ttt from students3)
                       %
-- 635723058
 (select ttt from students3)
                      ) 
                  and ((1=1)))
            on ((select xxxxxxxx from students3)
                   ^
-- 1302539390
 ref_3.xxxxxxxx)
          on ((1=1))
      where case when ((1<>1)) 
            and ((ref_2.student_id4 >
-- 1343606042
 (select student_id from students)
                  ) 
              and (ref_0.ttt >
-- 711645630
 (select student_id from students)
                  )) then ref_3.ttt else ref_3.ttt end
           >=
-- 246247255
 ref_1.ttt) as subq_0
where VALUES
-- 298662559
(
    subq_0.c0) >=
-- 653448036
 nullif(subq_0.c0,
    subq_0.c0)