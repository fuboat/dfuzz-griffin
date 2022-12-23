select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2
from 
  (select  
        ref_6.student_id2 as c0
      from 
        students3 as ref_0
                inner join students3 as ref_1
                on (ref_0.student_id4 <=
-- 719885386
 ref_1.student_id4)
              inner join students as ref_2
                  right join students as ref_3
                  on (ref_2.student_id3 = ref_3.student_id )
                inner join students as ref_4
                on (ref_2.student_id3 = ref_4.student_id )
              on ((8 LIKE
-- 783368690
 ref_2.student_id) 
                  and ((1<>1)))
            left join students3 as ref_5
            on (ref_2.student_id2 = ref_5.student_id4 )
          inner join students as ref_6
            inner join students3 as ref_7
            on (ref_6.student_id2 MOD
-- 1365180540
 ref_6.student_id2)
          on ((32 =
-- 596516649
 ref_6.student_id2) 
              and ((1=1)))
      where ref_2.student_id3 >=
-- 1350490027
 ref_7.student_id4) as subq_0
where subq_0.c0 >
-- 1025202362
 subq_0.c0