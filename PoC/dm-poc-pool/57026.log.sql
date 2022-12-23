select  
  57 as c0, 
  ref_0.student_id2 as c1, 
  ref_0.student_id as c2
from 
  students as ref_0
where EXISTS (
  select  
      subq_0.c19 as c0, 
      ref_2.student_id as c1
    from 
      (select  
              ref_1.student_id as c0, 
              ref_0.student_id as c1, 
              ref_1.student_id as c2, 
              ref_1.student_id as c3, 
              16 as c4, 
              ref_0.student_id as c5, 
              ref_1.student_id2 as c6, 
              ref_1.student_id as c7, 
              ref_1.student_id2 as c8, 
              ref_0.student_id as c9, 
              ref_0.student_id2 as c10, 
              ref_0.student_id2 as c11, 
              ref_0.student_id2 as c12, 
              ref_1.student_id as c13, 
              ref_0.student_id as c14, 
              ref_1.student_id as c15, 
              ref_1.student_id2 as c16, 
              ref_0.student_id as c17, 
              ref_0.student_id as c18, 
              ref_0.student_id2 as c19, 
              ref_1.student_id as c20
            from 
              students as ref_1
            where ((cast(null as DOUBLE) MOD
-- 2093428923
 ref_1.student_id) 
                and (ref_0.student_id <
-- 2008572202
 ref_1.student_id)) 
              or (((select student_id2 from students)
                     is NULL) 
                or (((select student_id2 from students)
                       is not NULL) 
                  or (ref_1.student_id >
-- 977987422
 ref_0.student_id)))) as subq_0
        inner join students as ref_2
            inner join students as ref_3
            on (ref_0.student_id <=
-- 376291125
 ref_3.student_id)
          inner join students as ref_4
              left join students as ref_5
              on (ref_5.student_id2 LIKE
-- 650376838
 ref_4.student_id)
            right join students as ref_6
            on (26 is NULL)
          on (ref_6.student_id2 is NULL)
        on (subq_0.c8 LIKE
-- 650376838
 ref_2.student_id)
    where ref_3.student_id is not NULL)