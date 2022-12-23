select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2
from 
  (select  
        ref_1.student_id2 as c0
      from 
        students as ref_0
          right join students as ref_1
          on ((1=1))
      where ref_0.student_id LIKE
-- 2138097522
 ref_0.student_id) as subq_0
where EXISTS (
  select  
      ref_2.student_id as c0
    from 
      students as ref_2
          left join students as ref_3
          on (27 is NULL)
        inner join students as ref_4
              left join students as ref_5
              on ((ref_4.student_id <=
-- 1643748889
 ref_5.student_id) 
                  or ((ref_4.student_id LIKE
-- 619736808
 ref_5.student_id2) 
                    or (ref_4.student_id LIKE
-- 619736808
 ref_4.student_id2)))
            inner join students as ref_6
            on (ref_5.student_id = ref_6.student_id )
          inner join students as ref_7
          on (ref_6.student_id LIKE
-- 619736808
 ref_6.student_id2)
        on ((select student_id from students)
               =
-- 1450751574
 (select student_id from students)
              )
    where EXISTS (
      select  
          100 as c0, 
          ref_6.student_id as c1
        from 
          (select  
                31 as c0, 
                ref_6.student_id as c1, 
                (select student_id2 from students)
                   as c2, 
                (select student_id2 from students)
                   as c3, 
                ref_6.student_id2 as c4, 
                ref_5.student_id as c5
              from 
                students as ref_8
              where ((1<>1)) 
                and (ref_7.student_id2 is not NULL)) as subq_1
        where ((ref_2.student_id >=
-- 254003001
 subq_1.c5) 
            or (((1=1)) 
              or ((subq_1.c5 =
-- 1450751574
 subq_1.c1) 
                and ((92 is NULL) 
                  or (ref_5.student_id2 LIKE
-- 400029408
 subq_0.c0))))) 
          and (ref_6.student_id MOD
-- 1335445327
 ref_3.student_id)))