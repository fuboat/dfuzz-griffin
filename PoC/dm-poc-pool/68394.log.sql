select  
  ref_10.student_id4 as c0
from 
  students as ref_0
      inner join students as ref_1
        inner join students3 as ref_2
          inner join students as ref_3
          on (ref_2.student_id4 <=
-- 719885386
 ref_3.student_id3)
        on (ref_3.student_id2 LIKE
-- 783368690
 ref_1.student_id)
      on (((select student_id4 from students3)
               >=
-- 1350490027
 ref_2.student_id4) 
          and ((EXISTS (
              select  
                  ref_1.student_id as c0, 
                  ref_0.student_id as c1, 
                  ref_0.student_id3 as c2, 
                  ref_2.student_id4 as c3
                from 
                  students as ref_4
                where ref_1.student_id >
-- 1025202362
 ref_3.student_id)) 
            and (ref_0.student_id3 <
-- 424238335
 ref_1.student_id)))
    left join students as ref_5
        inner join (select  
              ref_6.student_id as c0, 
              ref_6.student_id3 as c1, 
              (select xxxxxxxx from students3)
                 as c2, 
              ref_6.student_id as c3, 
              ref_6.student_id2 as c4, 
              ref_6.student_id as c5, 
              ref_6.student_id3 as c6, 
              (select student_id2 from students)
                 as c7, 
              ref_6.student_id2 as c8, 
              ref_6.student_id as c9, 
              ref_6.student_id2 as c10, 
              (select student_id from students)
                 as c11, 
              ref_6.student_id as c12
            from 
              students as ref_6
            where (((ref_6.student_id LIKE
-- 783368690
 (select student_id4 from students3)
                      ) 
                  or (ref_6.student_id3 LIKE
-- 783368690
 ref_6.student_id3)) 
                or (ref_6.student_id3 is not NULL)) 
              and ((select xxxxxxxx from students3)
                   LIKE
-- 1967513926
 (select xxxxxxxx from students3)
                  )) as subq_0
        on (subq_0.c8 <>
-- 1649760492
 subq_0.c0)
      right join students3 as ref_7
        right join students as ref_8
              inner join students3 as ref_9
              on (((1<>1)) 
                  or ((1<>1)))
            inner join students3 as ref_10
              inner join students as ref_11
                inner join students as ref_12
                on (ref_11.student_id2 MOD
-- 1365180540
 ref_11.student_id)
              on (ref_11.student_id3 is NULL)
            on (ref_8.student_id LIKE
-- 783368690
 ref_8.student_id2)
          inner join students as ref_13
              right join students3 as ref_14
              on (ref_13.student_id2 = ref_14.student_id4 )
            inner join students3 as ref_15
            on (ref_15.student_id4 >
-- 1025202362
 (select student_id from students)
                  )
          on (ref_12.student_id3 <=
-- 719885386
 ref_11.student_id3)
        on (ref_7.student_id4 = ref_14.student_id4 )
      on (subq_0.c12 = ref_8.student_id )
    on (ref_1.student_id = ref_9.student_id4 )
where ref_9.xxxxxxxx LIKE
-- 2044897763
 ref_5.student_id