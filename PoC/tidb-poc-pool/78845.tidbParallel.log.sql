select  
  ref_13.student_id2 as c0, 
  coalesce(ref_16.xxxxxxxx,
    coalesce(ref_15.xxxxxxxx,
      ref_4.xxxxxxxx)) as c1, 
  ref_11.student_id2 as c2, 
  subq_0.c0 as c3, 
  ref_10.student_id3 as c4, 
  ref_2.student_id2 as c5, 
  ref_9.ttt as c6
from 
  students as ref_0
          inner join students as ref_1
          on (ref_1.student_id3 is not NULL)
        right join students as ref_2
            left join students3 as ref_3
            on (ref_3.ttt !=
-- 1957747793
 ref_2.student_id)
          left join students3 as ref_4
          on (ref_4.student_id4 =
-- 780821396
 ref_4.xxxxxxxx)
        on (ref_0.student_id = ref_3.student_id4 )
      right join students3 as ref_5
        left join (select  
              ref_6.student_id as c0, 
              ref_6.student_id3 as c1
            from 
              students as ref_6
            where ref_6.student_id is not NULL) as subq_0
        on ((1=1))
      on (ref_3.student_id4 = ref_5.student_id4 )
    right join students as ref_7
              inner join students as ref_8
              on ((1=1))
            inner join students3 as ref_9
            on ((1<>1))
          right join students as ref_10
          on (ref_9.ttt <>
-- 1850952926
 ref_9.xxxxxxxx)
        inner join students as ref_11
          inner join students as ref_12
              inner join students as ref_13
              on ((select ttt from students3)
                     LIKE
-- 328298285
 (select xxxxxxxx from students3)
                    )
            inner join students3 as ref_14
            on (ref_12.student_id2 is NULL)
          on (ref_11.student_id3 = ref_12.student_id )
        on (ref_9.student_id4 = ref_14.student_id4 )
      inner join students3 as ref_15
        right join students3 as ref_16
        on (EXISTS (
            select  
                ref_16.student_id4 as c0, 
                ref_16.student_id4 as c1, 
                ref_16.student_id4 as c2
              from 
                students3 as ref_17
              where (1=1)))
      on (ref_16.student_id4 &&
-- 2114738097
 ref_16.student_id4)
    on ((1=1))
where VALUES
-- 6555366
(
    ref_13.student_id2) &
-- 855636226
 ref_4.ttt