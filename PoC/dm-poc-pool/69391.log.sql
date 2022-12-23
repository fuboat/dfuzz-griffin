select  
  subq_0.c0 as c0, 
  LTRIM
-- 2058657199
(
    cast(ref_10.xxxxxxxx as TEXT),
    cast(ref_12.xxxxxxxx as TEXT)) as c1, 
  ref_9.student_id as c2, 
  ref_7.student_id3 as c3, 
  ref_5.student_id4 as c4, 
  subq_0.c0 as c5, 
  ref_1.student_id2 as c6, 
  ref_1.student_id2 as c7, 
  ref_0.student_id as c8
from 
  students as ref_0
                right join students as ref_1
                on ((1=1))
              left join students3 as ref_2
              on (ref_1.student_id = ref_2.student_id4 )
            inner join students as ref_3
                inner join students3 as ref_4
                on (ref_3.student_id = ref_4.student_id4 )
              inner join students3 as ref_5
              on ((select student_id4 from students3)
                     LIKE
-- 1102520059
 ref_5.xxxxxxxx)
            on ((1=1))
          left join students as ref_6
          on (ref_0.student_id = ref_6.student_id )
        left join students as ref_7
          inner join students as ref_8
          on (ref_8.student_id2 is not NULL)
        on ((1=1))
      right join students as ref_9
            right join students3 as ref_10
            on (ref_9.student_id3 = ref_10.student_id4 )
          inner join students3 as ref_11
          on (ref_10.xxxxxxxx LIKE
-- 2044897763
 (select student_id from students)
                )
        right join students3 as ref_12
          inner join students as ref_13
            left join students as ref_14
            on (ref_13.student_id2 = ref_14.student_id )
          on ((ref_13.student_id3 MOD
-- 1365180540
 ref_14.student_id) 
              and (ref_13.student_id3 is NULL))
        on (((1<>1)) 
            or (ref_10.student_id4 LIKE
-- 1102520059
 cast(null as TEXT)))
      on ((EXISTS (
            select  
                ref_3.student_id as c0, 
                ref_12.student_id4 as c1
              from 
                students as ref_15
              where 4 LIKE
-- 1102520059
 ref_11.xxxxxxxx)) 
          and (ref_12.student_id4 is NULL))
    inner join (select  
          ref_16.student_id3 as c0, 
          ref_16.student_id as c1
        from 
          students as ref_16
        where (1=1)) as subq_0
    on ((1<>1))
where ref_8.student_id2 is not NULL