select  
  ref_6.student_id3 as c0
from 
  students3 as ref_0
    left join (select  
              ref_1.student_id as c0, 
              (select student_id from students)
                 as c1, 
              ref_1.student_id2 as c2, 
              ref_1.student_id3 as c3
            from 
              students as ref_1
            where (select ttt from students3)
                 *
-- 431211697
 null) as subq_0
        inner join students as ref_2
            right join students3 as ref_3
                left join students3 as ref_4
                on (ref_3.student_id4 = ref_4.student_id4 )
              inner join students3 as ref_5
              on (ref_4.student_id4 =
-- 1169432989
 (select ttt from students3)
                    )
            on ((((select xxxxxxxx from students3)
                       AND
-- 1025609941
 ref_3.xxxxxxxx) 
                  or (ref_2.student_id3 >
-- 1079952559
 ref_2.student_id3)) 
                and ((1<>1)))
          right join students as ref_6
          on (((1=1)) 
              or (ref_5.ttt is NULL))
        on (ref_5.student_id4 is NULL)
      left join students as ref_7
          inner join students as ref_8
          on ((1<>1))
        right join (select  
              ref_9.ttt as c0, 
              ref_9.student_id4 as c1, 
              ref_9.ttt as c2, 
              ref_9.student_id4 as c3, 
              ref_9.ttt as c4, 
              ref_9.student_id4 as c5, 
              ref_9.xxxxxxxx as c6, 
              ref_9.student_id4 as c7, 
              ref_9.ttt as c8, 
              ref_9.student_id4 as c9, 
              ref_9.xxxxxxxx as c10, 
              ref_9.student_id4 as c11, 
              ref_9.student_id4 as c12, 
              ref_9.xxxxxxxx as c13, 
              ref_9.xxxxxxxx as c14, 
              ref_9.ttt as c15
            from 
              students3 as ref_9
            where (1=1)) as subq_1
        on (subq_1.c4 OR
-- 272840964
 43)
      on (((1<>1)) 
          or (subq_1.c4 LIKE
-- 105152916
 ref_3.student_id4))
    on (ref_4.ttt >=
-- 10873705
 ref_4.xxxxxxxx)
where VALUES
-- 1936609430
(
    subq_1.c10) =
-- 672406711
 subq_1.c6