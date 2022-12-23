select  
  ELT
-- 38319831
(
    subq_1.c2,
    subq_1.c0) as c0
from 
  (select  
        case when ref_2.student_id4 is not NULL then ref_2.student_id4 else ref_2.student_id4 end
           as c0, 
        subq_0.c0 as c1, 
        11 as c2, 
        ref_2.xxxxxxxx as c3
      from 
        (select  
                ref_0.student_id3 as c0
              from 
                students as ref_0
                  left join students3 as ref_1
                  on (ref_1.ttt >
-- 1810425440
 ref_1.xxxxxxxx)
              where (ref_1.ttt OR
-- 474452274
 ref_0.student_id3) 
                or (ref_1.xxxxxxxx ^
-- 1077201467
 ref_1.student_id4)) as subq_0
          right join students3 as ref_2
            inner join students3 as ref_3
            on ((select xxxxxxxx from students3)
                   ^
-- 1971974089
 ref_2.ttt)
          on ((select student_id from students)
                 is not NULL)
      where 17 MOD
-- 2099748171
 ref_3.ttt) as subq_1
where nullif(null,
    case when subq_1.c0 >
-- 1104450510
 subq_1.c1 then VALUES
-- 69666210
(
        subq_1.c3) else VALUES
-- 69666210
(
        subq_1.c3) end
      ) &
-- 659713615
 subq_1.c3