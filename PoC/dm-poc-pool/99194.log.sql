select  
  ref_0.student_id2 as c0, 
  ref_1.student_id as c1, 
  54 as c2, 
  ref_1.student_id2 as c3, 
  ref_1.student_id2 as c4, 
  ref_0.student_id as c5, 
  (select student_id from students)
     as c6, 
  ref_1.student_id2 as c7, 
  ref_1.student_id as c8, 
  ref_1.student_id2 as c9, 
  ref_0.student_id as c10, 
  case when (ref_1.student_id LIKE
-- 1805816260
 ref_1.student_id) 
      and (ref_1.student_id =
-- 1607967721
 ref_1.student_id) then ref_1.student_id2 else ref_1.student_id2 end
     as c11, 
  ref_0.student_id2 as c12, 
  94 as c13
from 
  students as ref_0
    inner join students as ref_1
    on (EXISTS (
        select  
            ref_2.student_id2 as c0
          from 
            students as ref_2
          where (32 is not NULL) 
            and (ref_1.student_id2 is NULL)))
where EXISTS (
  select  
      ref_1.student_id2 as c0, 
      ref_1.student_id2 as c1, 
      ref_1.student_id2 as c2
    from 
      (select  
            ref_3.student_id as c0, 
            ref_1.student_id as c1, 
            ref_1.student_id2 as c2, 
            ref_4.student_id as c3, 
            87 as c4, 
            ref_4.student_id as c5, 
            ref_1.student_id2 as c6, 
            ref_1.student_id2 as c7
          from 
            students as ref_3
              right join students as ref_4
                left join students as ref_5
                on (EXISTS (
                    select  
                        ref_4.student_id as c0, 
                        ref_4.student_id2 as c1, 
                        ref_4.student_id2 as c2
                      from 
                        students as ref_6
                      where ref_4.student_id <=
-- 1918386023
 ref_1.student_id))
              on (((ref_4.student_id LIKE
-- 1602182790
 ref_1.student_id2) 
                    and ((1=1))) 
                  and (ref_0.student_id =
-- 1607967721
 ref_0.student_id))
          where ((select student_id2 from students)
                 is not NULL) 
            or (((select student_id2 from students)
                   is NULL) 
              or (ref_3.student_id is NULL))) as subq_0
    where EXISTS (
      select  
          ref_7.student_id2 as c0, 
          ref_1.student_id as c1, 
          (select student_id from students)
             as c2, 
          ref_1.student_id2 as c3, 
          ref_0.student_id as c4, 
          subq_0.c7 as c5, 
          ref_0.student_id2 as c6
        from 
          students as ref_7
        where ref_1.student_id ==
-- 2063762111
 ref_1.student_id))