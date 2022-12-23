select  
  case when 4 is not NULL then subq_0.c1 else subq_0.c1 end
     as c0, 
  UNHEX
-- 1321162058
(
    subq_0.c1) as c1, 
  (select student_id from students)
     as c2, 
  subq_0.c1 as c3, 
  subq_0.c7 as c4, 
  subq_0.c6 as c5, 
  (select student_id4 from students3)
     as c6, 
  subq_0.c12 as c7
from 
  (select  
        ref_6.student_id as c0, 
        ref_1.ttt as c1, 
        ref_3.student_id as c2, 
        ref_3.student_id3 as c3, 
        ref_3.student_id as c4, 
        ref_4.student_id3 as c5, 
        ref_7.xxxxxxxx as c6, 
        43 as c7, 
        ref_3.student_id as c8, 
        ref_6.student_id2 as c9, 
        ref_6.student_id2 as c10, 
        ref_4.student_id as c11, 
        ref_6.student_id3 as c12
      from 
        students as ref_0
                inner join students3 as ref_1
                on (ref_0.student_id = ref_1.student_id4 )
              right join students as ref_2
              on (ref_2.student_id2 is NULL)
            inner join students as ref_3
                right join students as ref_4
                on (ref_3.student_id3 = ref_4.student_id )
              inner join students3 as ref_5
              on (ref_4.student_id = ref_5.student_id4 )
            on (ref_1.xxxxxxxx &
-- 1728970330
 ref_0.student_id)
          inner join students as ref_6
            right join students3 as ref_7
            on ((1<>1))
          on (ref_5.xxxxxxxx AND
-- 1484058240
 ref_0.student_id2)
      where ref_7.xxxxxxxx LIKE
-- 1788637902
 ref_7.ttt) as subq_0
where case when subq_0.c1 &&
-- 713763099
 subq_0.c4 then nullif(subq_0.c8,
      subq_0.c9) else nullif(subq_0.c8,
      subq_0.c9) end
     ^
-- 354683507
 VALUES
-- 292133197
(
    subq_0.c1)