select  
  INET6_ATON
-- 791251530
(
    subq_0.c1) as c0, 
  subq_0.c2 as c1, 
  subq_0.c6 as c2, 
  subq_0.c7 as c3, 
  subq_0.c0 as c4, 
  subq_0.c2 as c5, 
  case when (1=1) then subq_0.c8 else subq_0.c8 end
     as c6, 
  subq_0.c10 as c7, 
  subq_0.c10 as c8
from 
  (select  
        ref_2.student_id3 as c0, 
        ref_4.student_id2 as c1, 
        (select student_id2 from students)
           as c2, 
        VALUES
-- 782630773
(
          ref_1.student_id4) as c3, 
        ref_4.student_id2 as c4, 
        ref_1.student_id4 as c5, 
        ref_0.ttt as c6, 
        ref_0.xxxxxxxx as c7, 
        ref_2.student_id as c8, 
        ref_6.student_id as c9, 
        ref_5.student_id2 as c10, 
        ref_1.student_id4 as c11
      from 
        students3 as ref_0
          right join students3 as ref_1
              left join students as ref_2
                  inner join students as ref_3
                  on (ref_2.student_id is NULL)
                right join students as ref_4
                on (ref_3.student_id2 = ref_4.student_id )
              on (ref_1.student_id4 = ref_2.student_id )
            inner join students as ref_5
              inner join students as ref_6
              on (ref_5.student_id = ref_6.student_id )
            on (ref_1.ttt is not NULL)
          on (((ref_4.student_id3 is NULL) 
                or ((1=1))) 
              or (ref_0.ttt /
-- 771151432
 ref_1.student_id4))
      where ref_1.xxxxxxxx AND
-- 1974806403
 ref_0.xxxxxxxx) as subq_0
where subq_0.c1 <>
-- 1850952926
 subq_0.c3