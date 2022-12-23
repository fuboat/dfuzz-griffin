select  
  subq_0.c4 as c0, 
  subq_0.c2 as c1
from 
  (select  
        ref_1.student_id3 as c0, 
        ref_1.student_id as c1, 
        ref_1.student_id as c2, 
        ref_4.student_id3 as c3, 
        ref_3.student_id as c4
      from 
        students as ref_0
          right join students as ref_1
                inner join students as ref_2
                on (ref_1.student_id3 = ref_2.student_id )
              inner join students as ref_3
              on (97 is NULL)
            left join students as ref_4
            on (ref_3.student_id3 = ref_4.student_id )
          on (ref_0.student_id = ref_1.student_id )
      where ref_1.student_id >=
-- 1025202362
 ref_4.student_id3) as subq_0
where subq_0.c2 <=
-- 424238335
 subq_0.c2