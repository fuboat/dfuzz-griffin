select distinct 
  subq_0.c7 as c0, 
  power
-- 1496424773
(
    case when null =
-- 1253207672
 (select student_id from students)
           then subq_0.c3 else subq_0.c3 end
      ,
    (select xxxxxxxx from students3)
      ) as c1, 
  subq_0.c1 as c2, 
  subq_0.c5 as c3
from 
  (select  
        ref_1.student_id as c0, 
        ref_0.student_id as c1, 
        ref_2.student_id as c2, 
        ref_4.student_id2 as c3, 
        ref_2.student_id2 as c4, 
        ref_3.student_id3 as c5, 
        ref_3.student_id3 as c6, 
        ref_5.student_id2 as c7, 
        ref_2.student_id as c8
      from 
        students as ref_0
            right join students as ref_1
            on ((69 is NULL) 
                and (null >
-- 1111783898
 null))
          left join students as ref_2
              right join students as ref_3
              on ((1<>1))
            left join students as ref_4
              inner join students as ref_5
              on ((ref_5.student_id is not NULL) 
                  or (((1=1)) 
                    or (ref_5.student_id2 |
-- 378469911
 null)))
            on ((select xxxxxxxx from students3)
                   >=
-- 1034514500
 ref_5.student_id)
          on ((1<>1))
      where (ref_1.student_id2 AND
-- 1144278050
 VALUES
-- 1001271361
(
            ref_0.student_id3)) 
        or ((select xxxxxxxx from students3)
             XOR
-- 1943003493
 ref_0.student_id3)) as subq_0
where (select ttt from students3)
     >=
-- 282828202
 case when (subq_0.c7 is not NULL) 
      and (case when (null &
-- 1548233367
 subq_0.c1) 
            or ((((select ttt from students3)
                     <=
-- 1447267605
 (select ttt from students3)
                    ) 
                and ((1=1))) 
              and (((1=1)) 
                and (subq_0.c8 is not NULL))) then null else null end
           LIKE
-- 1433102829
 subq_0.c4) then (select ttt from students3)
       else (select ttt from students3)
       end
    