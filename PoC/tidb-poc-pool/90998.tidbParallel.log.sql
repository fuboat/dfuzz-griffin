select  
  96 as c0, 
  case when JSON_REMOVE
-- 1786096879
(
        ref_2.ttt,
        ref_8.xxxxxxxx) %
-- 1058371774
 subq_0.c1 then subq_0.c0 else subq_0.c0 end
     as c1, 
  ref_4.ttt as c2
from 
  students3 as ref_0
            left join students3 as ref_1
            on (ref_0.student_id4 AND
-- 1065261921
 ref_0.xxxxxxxx)
          left join students3 as ref_2
          on (ref_2.xxxxxxxx =
-- 2058375451
 ref_0.student_id4)
        inner join students3 as ref_3
        on ((1<>1))
      inner join students3 as ref_4
      on (ref_4.student_id4 MOD
-- 1440727863
 case when ref_1.student_id4 AND
-- 1065261921
 ref_2.xxxxxxxx then ref_0.student_id4 else ref_0.student_id4 end
            )
    right join students as ref_5
          inner join students as ref_6
          on (ref_5.student_id MOD
-- 460431190
 null)
        right join students3 as ref_7
          inner join students3 as ref_8
          on ((1<>1))
        on (ref_7.xxxxxxxx |
-- 382839441
 ref_5.student_id3)
      inner join (select  
            (select student_id2 from students)
               as c0, 
            ref_9.student_id4 as c1
          from 
            students3 as ref_9
          where ref_9.xxxxxxxx =
-- 2110122439
 ref_9.ttt) as subq_0
      on (subq_0.c1 |
-- 1231974323
 ref_8.xxxxxxxx)
    on (ref_2.ttt &
-- 1625828236
 null)
where ref_3.xxxxxxxx /
-- 441190821
 VALUES
-- 1499833713
(
    ref_2.ttt)