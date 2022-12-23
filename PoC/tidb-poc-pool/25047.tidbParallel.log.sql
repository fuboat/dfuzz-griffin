select  
  subq_0.c0 as c0, 
  subq_0.c3 as c1, 
  subq_0.c0 as c2
from 
  (select  
        ref_7.student_id2 as c0, 
        ref_4.ttt as c1, 
        ref_2.student_id as c2, 
        ref_7.student_id as c3, 
        ref_7.student_id as c4
      from 
        students as ref_0
                  inner join students as ref_1
                  on (ref_0.student_id2 is not NULL)
                inner join students as ref_2
                on (EXISTS (
                    select  
                        ref_3.student_id3 as c0, 
                        ref_2.student_id as c1, 
                        ref_0.student_id2 as c2, 
                        ref_0.student_id as c3
                      from 
                        students as ref_3
                      where ref_3.student_id is NULL))
              right join students3 as ref_4
              on ((ref_0.student_id2 is not NULL) 
                  or ((1<>1)))
            inner join students3 as ref_5
            on (ref_5.xxxxxxxx %
-- 607438234
 ref_5.xxxxxxxx)
          left join students3 as ref_6
            right join students as ref_7
              inner join students as ref_8
              on (null &
-- 1021843957
 ref_7.student_id2)
            on (ref_6.student_id4 = ref_8.student_id )
          on (ref_6.student_id4 is NULL)
      where ref_8.student_id2 is NULL) as subq_0
where nullif(null,
    VALUES
-- 452886367
(
      subq_0.c1)) XOR
-- 1413530823
 subq_0.c1