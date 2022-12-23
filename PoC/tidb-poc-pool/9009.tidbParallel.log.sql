select  
  UPPER
-- 263692433
(
    subq_0.c0) as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2
from 
  students as ref_0
    inner join (select  
          ref_2.ttt as c0
        from 
          students3 as ref_1
            right join students3 as ref_2
                right join students as ref_3
                on (ref_2.xxxxxxxx >
-- 1136088669
 ref_2.xxxxxxxx)
              right join students3 as ref_4
                  left join students as ref_5
                  on (ref_4.student_id4 = ref_5.student_id )
                inner join students as ref_6
                on ((1=1))
              on (ref_6.student_id OR
-- 530856066
 ref_5.student_id)
            on ((1<>1))
        where ref_1.student_id4 is not NULL) as subq_0
    on (ref_0.student_id3 is not NULL)
where (VALUES
-- 1351596634
(
      subq_0.c0) OR
-- 861362165
 subq_0.c0) 
  or ((select xxxxxxxx from students3)
       ||
-- 1705476709
 subq_0.c0)