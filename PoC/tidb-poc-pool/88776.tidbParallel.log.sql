select  
  subq_1.c2 as c0, 
  subq_0.c2 as c1, 
  subq_1.c1 as c2, 
  (select student_id2 from students)
     as c3, 
  subq_0.c2 as c4, 
  subq_0.c1 as c5, 
  subq_0.c2 as c6, 
  subq_0.c1 as c7, 
  JSON_DEPTH
-- 1021249238
(
    subq_1.c5) as c8
from 
  (select  
          ref_0.student_id as c0, 
          ref_0.student_id3 as c1, 
          ref_0.student_id2 as c2
        from 
          students as ref_0
        where (1<>1)) as subq_0
    left join (select  
          LEFT
-- 923046588
(
            ref_2.student_id4,
            ref_3.xxxxxxxx) as c0, 
          ref_5.student_id2 as c1, 
          50 as c2, 
          ref_5.student_id as c3, 
          ref_2.ttt as c4, 
          ref_4.xxxxxxxx as c5, 
          ref_5.student_id as c6
        from 
          students3 as ref_1
              left join students3 as ref_2
              on (ref_2.student_id4 |
-- 1231974323
 ref_1.xxxxxxxx)
            right join students3 as ref_3
              right join students3 as ref_4
                left join students as ref_5
                on (ref_4.student_id4 = ref_5.student_id )
              on (ref_4.xxxxxxxx is not NULL)
            on (ref_4.ttt ^
-- 941883880
 ref_5.student_id3)
        where ref_2.xxxxxxxx =
-- 1177787814
 ref_4.student_id4) as subq_1
    on (subq_1.c3 is NULL)
where ((subq_1.c5 <
-- 338872657
 subq_0.c1) 
    or (subq_0.c2 is NULL)) 
  and (subq_1.c0 |
-- 2095255472
 VALUES
-- 1976594918
(
      subq_1.c4))