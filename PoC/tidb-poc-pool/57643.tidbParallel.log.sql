select  
  ref_9.student_id as c0, 
  ref_8.student_id4 as c1, 
  ref_2.student_id2 as c2, 
  ref_1.ttt as c3, 
  subq_1.c2 as c4, 
  ref_1.xxxxxxxx as c5
from 
  students as ref_0
          inner join students3 as ref_1
            inner join students as ref_2
            on (ref_1.student_id4 = ref_2.student_id )
          on (ref_0.student_id3 is NULL)
        inner join students as ref_3
        on (ref_1.xxxxxxxx &&
-- 791698927
 ref_1.ttt)
      inner join (select  
              ref_4.student_id as c0, 
              ref_4.student_id as c1, 
              ref_4.student_id as c2
            from 
              students as ref_4
            where (1<>1)) as subq_0
        right join (select  
              ref_5.student_id4 as c0, 
              ref_5.xxxxxxxx as c1, 
              ref_7.student_id2 as c2, 
              94 as c3, 
              ref_5.student_id4 as c4, 
              ref_6.ttt as c5
            from 
              students3 as ref_5
                  left join students3 as ref_6
                  on (ref_5.student_id4 = ref_6.student_id4 )
                inner join students as ref_7
                on (ref_7.student_id *
-- 150122846
 ref_5.student_id4)
            where (select student_id from students)
                 /
-- 1605894428
 ref_5.xxxxxxxx) as subq_1
        on ((subq_1.c2 is NULL) 
            and (subq_1.c1 <
-- 933110197
 subq_1.c5))
      on (ref_1.xxxxxxxx >=
-- 1280321648
 ref_2.student_id3)
    inner join students3 as ref_8
      right join students as ref_9
      on (ref_8.student_id4 = ref_9.student_id )
    on (ref_1.xxxxxxxx >
-- 246247255
 VALUES
-- 540380270
(
          subq_1.c4))
where ref_2.student_id2 MOD
-- 1175526309
 ref_2.student_id