select  
  subq_0.c3 as c0
from 
  (select  
          ref_2.xxxxxxxx as c0, 
          ref_2.student_id4 as c1, 
          ref_0.student_id4 as c2, 
          ref_2.student_id4 as c3, 
          (select student_id from students)
             as c4
        from 
          students3 as ref_0
              inner join students as ref_1
              on (ref_0.student_id4 *
-- 1231192379
 ref_1.student_id3)
            inner join students3 as ref_2
            on (ref_0.student_id4 AND
-- 1144278050
 ref_0.student_id4)
        where (ref_0.ttt LIKE
-- 1328104339
 ref_2.ttt) 
          and (ref_0.xxxxxxxx !=
-- 1315634022
 ref_0.xxxxxxxx)) as subq_0
    right join students as ref_3
    on (subq_0.c4 = ref_3.student_id )
where ((subq_0.c1 ||
-- 703550253
 subq_0.c1) 
    or ((null XOR
-- 159473059
 concat
-- 807869145
(
          VALUES
-- 761267672
(
            subq_0.c0),
          (select student_id4 from students3)
            )) 
      or ((select ttt from students3)
           is not NULL))) 
  and (83 is not NULL)