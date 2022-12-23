select  
  subq_0.c2 as c0, 
  subq_0.c5 as c1
from 
  (select  
        ref_0.student_id4 as c0, 
        ref_1.student_id2 as c1, 
        48 as c2, 
        ref_3.student_id3 as c3, 
        (select xxxxxxxx from students3)
           as c4, 
        ref_1.student_id as c5, 
        ref_5.student_id2 as c6
      from 
        students3 as ref_0
          left join students as ref_1
                  inner join students as ref_2
                  on ((select xxxxxxxx from students3)
                         <
-- 1529195746
 null)
                left join students as ref_3
                on ((1=1))
              right join students as ref_4
              on (null <
-- 1351797369
 null)
            inner join students as ref_5
            on (ref_2.student_id2 is NULL)
          on (ref_0.student_id4 = ref_1.student_id )
      where ref_0.xxxxxxxx <
-- 1529195746
 null) as subq_0
where subq_0.c1 LIKE
-- 1380171692
 VALUES
-- 782630773
(
    subq_0.c4)