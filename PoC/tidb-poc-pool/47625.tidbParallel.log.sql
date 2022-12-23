select  
  subq_0.c2 as c0, 
  nullif(subq_0.c0,
    subq_0.c0) as c1
from 
  (select  
        ref_0.student_id2 as c0, 
        (select student_id4 from students3)
           as c1, 
        ref_1.student_id2 as c2, 
        ref_0.student_id3 as c3, 
        ref_1.student_id3 as c4, 
        ref_1.student_id as c5
      from 
        students as ref_0
          right join students as ref_1
            right join students as ref_2
            on (ref_1.student_id3 = ref_2.student_id )
          on (ref_2.student_id XOR
-- 2045826607
 (select ttt from students3)
                )
      where null MOD
-- 337453826
 case when 26 <>
-- 1953443376
 ref_0.student_id then VALUES
-- 420544861
(
            ref_2.student_id3) else VALUES
-- 420544861
(
            ref_2.student_id3) end
          ) as subq_0
where EXISTS (
  select  
      subq_0.c3 as c0, 
      subq_1.c5 as c1, 
      subq_0.c5 as c2, 
      subq_0.c4 as c3, 
      subq_1.c2 as c4, 
      nullif((select student_id2 from students)
          ,
        subq_1.c0) as c5
    from 
      (select  
            subq_0.c4 as c0, 
            subq_0.c1 as c1, 
            ref_3.student_id2 as c2, 
            ref_3.student_id as c3, 
            ref_4.ttt as c4, 
            ref_4.student_id4 as c5
          from 
            students as ref_3
              left join students3 as ref_4
              on (ref_4.xxxxxxxx is NULL)
          where ref_4.xxxxxxxx <=
-- 707900973
 27) as subq_1
    where subq_0.c2 is NULL)