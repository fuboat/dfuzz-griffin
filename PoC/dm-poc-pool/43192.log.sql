WITH 
jennifer_0 AS (select distinct 
    subq_0.c1 as c0
  from 
    (select  
          ref_0.student_id as c0, 
          ref_0.student_id as c1, 
          ref_0.student_id2 as c2, 
          case when (ref_0.student_id LIKE
-- 1243128425
 ref_0.student_id2) 
              and (EXISTS (
                select  
                    ref_1.student_id2 as c0, 
                    ref_0.student_id as c1
                  from 
                    students as ref_1
                  where ref_1.student_id LIKE
-- 1243128425
 ref_0.student_id2)) then ref_0.student_id2 else ref_0.student_id2 end
             as c3, 
          ref_0.student_id2 as c4
        from 
          students as ref_0
        where ref_0.student_id LIKE
-- 1075156181
 ref_0.student_id) as subq_0
  where (((1=1)) 
      or (subq_0.c1 =
-- 25314788
 subq_0.c0)) 
    and (EXISTS (
      select  
          subq_0.c3 as c0, 
          subq_0.c4 as c1, 
          ref_2.student_id as c2, 
          subq_0.c1 as c3, 
          55 as c4, 
          17 as c5, 
          subq_0.c1 as c6, 
          ref_2.student_id2 as c7, 
          ref_2.student_id2 as c8, 
          ref_2.student_id as c9, 
          ref_2.student_id as c10, 
          ref_2.student_id2 as c11, 
          ref_2.student_id2 as c12, 
          subq_0.c1 as c13, 
          subq_0.c3 as c14
        from 
          students as ref_2
        where ((1=1)) 
          or (subq_0.c0 =
-- 25314788
 subq_0.c0))))
select  
    ref_6.c0 as c0, 
    ref_4.student_id as c1, 
    28 as c2
  from 
    students as ref_3
      inner join students as ref_4
          inner join jennifer_0 as ref_5
          on (ref_4.student_id = ref_5.c0 )
        left join jennifer_0 as ref_6
          right join students as ref_7
          on (((1<>1)) 
              or (ref_6.c0 <>
-- 427107603
 ref_7.student_id))
        on (((1=1)) 
            or (EXISTS (
              select  
                  ref_5.c0 as c0
                from 
                  students as ref_8
                where ref_8.student_id >
-- 1262129793
 ref_6.c0)))
      on (ref_3.student_id = ref_6.c0 )
  where (1=1)
