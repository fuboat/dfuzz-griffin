select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1
from 
  (select  
        ref_1.xxxxxxxx as c0
      from 
        students as ref_0
            left join students3 as ref_1
                inner join students as ref_2
                on (((ref_2.student_id LIKE
-- 783368690
 ref_2.student_id2) 
                      and ((1<>1))) 
                    and ((ref_2.student_id2 =
-- 596516649
 ref_1.student_id4) 
                      or (ref_1.xxxxxxxx LIKE
-- 1967513926
 ref_1.xxxxxxxx)))
              inner join students as ref_3
                inner join students as ref_4
                on (ref_3.student_id3 = ref_4.student_id )
              on (ref_1.xxxxxxxx LIKE
-- 1967513926
 ref_1.xxxxxxxx)
            on (ref_4.student_id is NULL)
          left join students3 as ref_5
          on (ref_3.student_id2 = ref_5.student_id4 )
      where ref_3.student_id2 !=
-- 1804289383
 ref_3.student_id) as subq_0
where subq_0.c0 is NULL