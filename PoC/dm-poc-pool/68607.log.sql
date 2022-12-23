select  
  (select student_id3 from students)
     as c0, 
  REGEXP_SUBSTR
-- 1343606042
(
    cast(ref_7.student_id3 as INT),
    cast(ref_5.xxxxxxxx as TEXT)) as c1
from 
  students3 as ref_0
        right join students as ref_1
          left join students as ref_2
            left join students as ref_3
            on ((select student_id from students)
                   MOD
-- 1365180540
 ref_3.student_id2)
          on (ref_3.student_id2 LIKE
-- 1102520059
 cast(null as TEXT))
        on (ref_1.student_id3 LIKE
-- 783368690
 ref_2.student_id)
      inner join students as ref_4
          inner join students3 as ref_5
          on (ref_4.student_id = ref_5.student_id4 )
        inner join students3 as ref_6
          right join students as ref_7
            right join students as ref_8
              right join students as ref_9
                right join students3 as ref_10
                on (20 MOD
-- 1365180540
 ref_10.student_id4)
              on (EXISTS (
                  select  
                      ref_8.student_id2 as c0, 
                      ref_8.student_id2 as c1
                    from 
                      students as ref_11
                    where ref_9.student_id2 <
-- 424238335
 ref_10.student_id4))
            on ((1<>1))
          on (EXISTS (
              select  
                  ref_10.student_id4 as c0, 
                  ref_12.xxxxxxxx as c1, 
                  32 as c2, 
                  ref_6.student_id4 as c3
                from 
                  students3 as ref_12
                where (ref_9.student_id is NULL) 
                  and (ref_8.student_id <
-- 424238335
 ref_9.student_id3)))
        on (ref_8.student_id3 LIKE
-- 1102520059
 ref_6.xxxxxxxx)
      on (ref_1.student_id2 >
-- 1025202362
 ref_3.student_id2)
    left join students as ref_13
    on (ref_8.student_id = ref_13.student_id )
where ref_5.student_id4 >
-- 1025202362
 ref_7.student_id2