select  
  subq_1.c0 as c0, 
  subq_1.c0 as c1, 
  subq_1.c0 as c2, 
  subq_0.c0 as c3
from 
  (select  
          ref_4.xxxxxxxx as c0, 
          ref_1.ttt as c1, 
          ref_0.student_id4 as c2
        from 
          students3 as ref_0
              right join students3 as ref_1
              on (ref_0.student_id4 is NULL)
            inner join students3 as ref_2
                right join students as ref_3
                  left join students3 as ref_4
                  on (ref_4.ttt is NULL)
                on (ref_2.xxxxxxxx is NULL)
              inner join students3 as ref_5
              on (ref_4.ttt AND
-- 1679895436
 ref_2.xxxxxxxx)
            on (ref_0.student_id4 = ref_4.student_id4 )
        where ((1<>1)) 
          and (ref_0.xxxxxxxx <=
-- 2113903881
 (select student_id4 from students3)
              )) as subq_0
    right join (select  
          ref_6.student_id2 as c0
        from 
          students as ref_6
            right join students as ref_7
            on (null ^
-- 427355115
 (select xxxxxxxx from students3)
                  )
        where (1<>1)) as subq_1
    on (subq_1.c0 /
-- 1789366143
 subq_1.c0)
where subq_0.c1 /
-- 1476153275
 VALUES
-- 2086888837
(
    subq_0.c0)