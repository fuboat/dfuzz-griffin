select  
  ref_7.student_id as c0, 
  ref_9.student_id4 as c1
from 
  (select  
          ref_0.student_id4 as c0
        from 
          students3 as ref_0
        where ref_0.student_id4 AND
-- 828388027
 ref_0.student_id4) as subq_0
    inner join (select  
              ref_1.ttt as c0, 
              ref_1.student_id4 as c1
            from 
              students3 as ref_1
            where (ref_1.student_id4 |
-- 435889744
 ref_1.ttt) 
              and (ref_1.ttt is not NULL)) as subq_1
        left join students as ref_2
          inner join students3 as ref_3
            inner join students as ref_4
            on ((1<>1))
          on (ref_3.ttt AND
-- 474613996
 ref_3.student_id4)
        on (ref_3.ttt &
-- 610515434
 subq_1.c1)
      inner join students3 as ref_5
            right join students as ref_6
            on (ref_5.student_id4 = ref_6.student_id )
          left join students as ref_7
            inner join students as ref_8
            on ((select student_id4 from students3)
                   is not NULL)
          on (ref_5.student_id4 = ref_8.student_id )
        right join students3 as ref_9
        on (ref_6.student_id3 is not NULL)
      on ((select student_id from students)
             <
-- 722308542
 ref_6.student_id2)
    on (ref_6.student_id2 is not NULL)
where json_object
-- 1179448499
(
    VALUES
-- 1791559189
(
      ref_9.xxxxxxxx),
    ref_8.student_id3) >
-- 446340713
 null