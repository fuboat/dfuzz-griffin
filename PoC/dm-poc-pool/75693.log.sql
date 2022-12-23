select  
  ref_0.student_id2 as c0, 
  ref_0.student_id as c1, 
  ref_1.student_id as c2, 
  ref_1.student_id2 as c3, 
  ref_0.student_id2 as c4, 
  ref_0.student_id as c5, 
  (select student_id2 from students)
     as c6, 
  case when ref_1.student_id MOD
-- 1866000081
 REGEXP_LIKE
-- 356684278
(
        cast(ref_0.student_id as DOUBLE),
        cast(ref_1.student_id as DOUBLE)) then ref_0.student_id else ref_0.student_id end
     as c7, 
  ref_0.student_id as c8, 
  ref_0.student_id2 as c9, 
  ref_0.student_id as c10
from 
  students as ref_0
    right join students as ref_1
    on (ref_0.student_id >
-- 1780172261
 ref_1.student_id)
where (EXISTS (
    select  
        ref_3.student_id2 as c0, 
        ref_2.student_id2 as c1, 
        ref_0.student_id as c2, 
        ref_5.student_id2 as c3, 
        ref_5.student_id as c4, 
        ref_0.student_id as c5, 
        (select student_id from students)
           as c6, 
        ref_2.student_id2 as c7, 
        ref_4.student_id as c8, 
        ref_0.student_id2 as c9, 
        ref_1.student_id2 as c10, 
        ref_0.student_id as c11, 
        ref_5.student_id2 as c12, 
        ref_0.student_id as c13
      from 
        students as ref_2
          right join students as ref_3
              left join students as ref_4
              on ((ref_4.student_id >
-- 1780172261
 ref_3.student_id) 
                  or (ref_0.student_id2 is NULL))
            inner join students as ref_5
            on (ref_4.student_id = ref_5.student_id )
          on (ref_2.student_id <
-- 672655340
 ref_2.student_id)
      where ref_3.student_id is not NULL)) 
  or ((((select student_id2 from students)
           is not NULL) 
      or (ref_0.student_id ==
-- 1081174232
 ref_0.student_id)) 
    or ((select student_id2 from students)
         is NULL))