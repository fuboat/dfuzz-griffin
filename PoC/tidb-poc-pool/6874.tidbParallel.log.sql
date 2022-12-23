select  
  subq_1.c5 as c0, 
  44 as c1
from 
  students as ref_0
          inner join students as ref_1
          on ((select xxxxxxxx from students3)
                 =
-- 195740084
 (select ttt from students3)
                )
        right join students3 as ref_2
            inner join students3 as ref_3
              left join students3 as ref_4
                right join students as ref_5
                on ((1=1))
              on (ref_3.xxxxxxxx AND
-- 1498617647
 ref_3.xxxxxxxx)
            on (ref_2.student_id4 = ref_5.student_id )
          left join students as ref_6
          on (null <=
-- 1665947468
 null)
        on ((ref_4.xxxxxxxx <>
-- 1057467587
 ref_3.xxxxxxxx) 
            or (ref_4.xxxxxxxx ^
-- 1894519218
 ref_3.xxxxxxxx))
      inner join students as ref_7
        right join students3 as ref_8
        on (ref_7.student_id = ref_8.student_id4 )
      on (ref_3.xxxxxxxx <
-- 889023311
 VALUES
-- 925357509
(
            ref_2.xxxxxxxx))
    right join (select  
              ref_9.student_id4 as c0, 
              ref_9.xxxxxxxx as c1, 
              ref_9.ttt as c2, 
              ref_9.student_id4 as c3, 
              ref_9.xxxxxxxx as c4
            from 
              students3 as ref_9
            where ref_9.student_id4 |
-- 2033505236
 ref_9.student_id4) as subq_0
        right join students as ref_10
          right join students3 as ref_11
          on (ref_11.ttt &&
-- 959997301
 ref_10.student_id3)
        on (subq_0.c1 = ref_11.xxxxxxxx )
      inner join students as ref_12
          inner join students3 as ref_13
            inner join students3 as ref_14
              left join students as ref_15
              on (ref_14.xxxxxxxx =
-- 195740084
 ref_14.ttt)
            on ((ref_13.student_id4 /
-- 1605908235
 ref_13.ttt) 
                and (ref_14.xxxxxxxx LIKE
-- 1402961682
 ref_13.student_id4))
          on (ref_12.student_id3 = ref_15.student_id )
        left join (select  
              ref_16.xxxxxxxx as c0, 
              ref_16.xxxxxxxx as c1, 
              ref_16.xxxxxxxx as c2, 
              ref_16.xxxxxxxx as c3, 
              ref_16.xxxxxxxx as c4, 
              ref_16.xxxxxxxx as c5, 
              ref_16.ttt as c6
            from 
              students3 as ref_16
            where ref_16.xxxxxxxx AND
-- 1974806403
 ref_16.student_id4) as subq_1
        on (ref_14.student_id4 is NULL)
      on (subq_1.c5 LIKE
-- 1402961682
 (select student_id from students)
            )
    on (ref_5.student_id3 %
-- 412776091
 ref_8.student_id4)
where (1=1)