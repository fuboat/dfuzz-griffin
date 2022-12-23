WITH 
jennifer_0 AS (select  
    cast(nullif(ref_0.student_id,
      ref_0.student_id) as DOUBLE) as c0, 
    ref_0.student_id2 as c1
  from 
    students as ref_0
  where ref_0.student_id MOD
-- 1286325968
 ref_0.student_id), 

jennifer_1 AS (select  
    subq_0.c0 as c0
  from 
    (select  
          case when EXISTS (
              select  
                  ref_2.student_id as c0, 
                  ref_2.student_id2 as c1, 
                  ref_2.student_id as c2, 
                  ref_1.student_id as c3, 
                  ref_2.student_id as c4, 
                  ref_2.student_id2 as c5, 
                  ref_2.student_id2 as c6
                from 
                  students as ref_2
                where (ref_1.student_id is NULL) 
                  or (ref_2.student_id LIKE
-- 1930703970
 (select student_id2 from students)
                      )) then ref_1.student_id else ref_1.student_id end
             as c0, 
          ref_1.student_id2 as c1, 
          ref_1.student_id2 as c2, 
          ref_1.student_id as c3
        from 
          students as ref_1
        where (select student_id2 from students)
             is NULL) as subq_0
  where subq_0.c0 <
-- 1018238965
 case when subq_0.c0 <>
-- 8716185
 subq_0.c3 then subq_0.c0 else subq_0.c0 end
      )
select  
    subq_1.c0 as c0, 
    case when (1=1) then subq_1.c5 else subq_1.c5 end
       as c1
  from 
    (select  
          ref_4.c1 as c0, 
          ref_3.c0 as c1, 
          ref_4.c1 as c2, 
          ref_5.c0 as c3, 
          ref_3.c0 as c4, 
          ref_4.c0 as c5
        from 
          jennifer_1 as ref_3
              right join jennifer_0 as ref_4
              on (ref_4.c0 MOD
-- 1286325968
 ref_3.c0)
            right join jennifer_1 as ref_5
            on (ref_4.c0 >
-- 1877365898
 ref_4.c0)
        where (1<>1)) as subq_1
  where subq_1.c3 LIKE
-- 188330210
 subq_1.c3
