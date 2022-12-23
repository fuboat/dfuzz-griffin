select  
  subq_0.c0 as c0, 
  subq_0.c1 as c1, 
  subq_0.c0 as c2, 
  subq_0.c0 as c3, 
  (select student_id4 from students3)
     as c4, 
  subq_0.c0 as c5, 
  nullif(subq_0.c1,
    case when ((subq_0.c1 is not NULL) 
          or (subq_0.c0 <=
-- 1136968674
 null)) 
        or (subq_0.c1 is NULL) then subq_0.c1 else subq_0.c1 end
      ) as c6, 
  subq_0.c1 as c7, 
  subq_0.c0 as c8
from 
  (select  
        ref_4.ttt as c0, 
        ref_3.student_id as c1
      from 
        students3 as ref_0
          right join students as ref_1
              left join students3 as ref_2
                inner join students as ref_3
                on (ref_2.student_id4 = ref_3.student_id )
              on (ref_1.student_id = ref_3.student_id )
            right join students3 as ref_4
            on ((1=1))
          on (ref_2.xxxxxxxx <
-- 1403877784
 ref_0.ttt)
      where ref_4.xxxxxxxx AND
-- 1078817551
 ref_1.student_id) as subq_0
where CEIL
-- 547014966
(
    STRCMP
-- 941321103
(
      VALUES
-- 2014702939
(
        subq_0.c1),
      subq_0.c1)) >
-- 392816597
 case when subq_0.c0 is not NULL then subq_0.c1 else subq_0.c1 end
    