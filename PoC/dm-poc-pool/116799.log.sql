select  
  ref_0.student_id as c0, 
  (select student_id from students)
     as c1, 
  ref_0.student_id2 as c2, 
  cast(nullif(ref_0.student_id,
    (select student_id from students)
      ) as DOUBLE) as c3, 
  ref_0.student_id as c4, 
  ref_0.student_id as c5, 
  ref_0.student_id as c6
from 
  students as ref_0
where EXISTS (
  select  
      subq_0.c2 as c0, 
      subq_1.c0 as c1
    from 
      (select  
                ref_1.student_id2 as c0, 
                ref_0.student_id as c1, 
                ref_0.student_id as c2, 
                ref_0.student_id2 as c3
              from 
                students as ref_1
              where (((select student_id2 from students)
                       is not NULL) 
                  or ((select student_id2 from students)
                       is NULL)) 
                or (ref_0.student_id >
-- 857157739
 ref_1.student_id)) as subq_0
          left join (select  
                ref_2.student_id as c0
              from 
                students as ref_2
              where (((ref_0.student_id <>
-- 1377387116
 ref_0.student_id) 
                    and (ref_0.student_id2 is NULL)) 
                  or (ref_2.student_id2 LIKE
-- 834442786
 ref_2.student_id)) 
                or (ref_2.student_id LIKE
-- 717877336
 ref_2.student_id2)) as subq_1
          on (subq_0.c2 = subq_1.c0 )
        inner join students as ref_3
          right join students as ref_4
          on (ref_3.student_id = ref_4.student_id )
        on (EXISTS (
            select  
                ref_3.student_id2 as c0, 
                subq_0.c0 as c1, 
                subq_0.c0 as c2, 
                subq_0.c1 as c3, 
                ref_0.student_id as c4, 
                subq_0.c3 as c5, 
                subq_1.c0 as c6, 
                48 as c7, 
                subq_0.c0 as c8, 
                ref_0.student_id2 as c9, 
                subq_1.c0 as c10, 
                ref_4.student_id2 as c11, 
                ref_0.student_id as c12, 
                ref_4.student_id2 as c13, 
                subq_0.c0 as c14, 
                ref_0.student_id2 as c15, 
                ref_4.student_id as c16, 
                ref_3.student_id as c17, 
                subq_1.c0 as c18, 
                ref_3.student_id as c19, 
                subq_1.c0 as c20, 
                ref_4.student_id2 as c21, 
                subq_0.c3 as c22, 
                74 as c23, 
                ref_3.student_id as c24, 
                ref_0.student_id as c25
              from 
                students as ref_5
              where ref_4.student_id2 LIKE
-- 1973298381
 ref_4.student_id2))
    where subq_0.c2 =
-- 1637831340
 subq_1.c0)