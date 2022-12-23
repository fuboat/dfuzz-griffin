select  
  subq_0.c3 as c0, 
  coalesce(subq_0.c1,
    case when subq_0.c1 <=
-- 1884167637
 subq_0.c2 then subq_0.c0 else subq_0.c0 end
      ) as c1, 
  subq_0.c4 as c2, 
  subq_0.c2 as c3, 
  (select student_id2 from students)
     as c4
from 
  (select  
        ref_0.student_id4 as c0, 
        ref_6.student_id2 as c1, 
        ref_3.student_id as c2, 
        ref_4.xxxxxxxx as c3, 
        ref_0.student_id4 as c4
      from 
        students3 as ref_0
              inner join students3 as ref_1
              on ((80 is not NULL) 
                  and (ref_0.xxxxxxxx <>
-- 1823089412
 ref_1.ttt))
            inner join students as ref_2
            on (ref_1.xxxxxxxx is not NULL)
          left join students as ref_3
              right join students3 as ref_4
              on (ref_3.student_id3 = ref_4.student_id4 )
            left join students3 as ref_5
              left join students as ref_6
              on ((select student_id4 from students3)
                     <>
-- 1876855542
 88)
            on (ref_3.student_id2 = ref_5.student_id4 )
          on ((select xxxxxxxx from students3)
                 AND
-- 1583571043
 ref_5.ttt)
      where VALUES
-- 925357509
(
          ref_0.xxxxxxxx) %
-- 1131176229
 ref_1.student_id4) as subq_0
where subq_0.c4 LIKE
-- 136495343
 case when ((subq_0.c4 <
-- 243268139
 null) 
        and ((1<>1))) 
      and (subq_0.c2 XOR
-- 2077211388
 subq_0.c3) then null else null end
    