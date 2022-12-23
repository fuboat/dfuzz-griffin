WITH 
jennifer_0 AS (select  
    subq_0.c3 as c0
  from 
    (select  
          ref_0.student_id2 as c0, 
          (select student_id from students)
             as c1, 
          ref_0.student_id as c2, 
          ref_0.student_id2 as c3, 
          ref_0.student_id as c4
        from 
          students as ref_0
        where (1<>1)) as subq_0
  where subq_0.c2 MOD
-- 147489676
 cast(coalesce(cast(null as DOUBLE),
      subq_0.c2) as DOUBLE)), 

jennifer_1 AS (select  
    subq_1.c0 as c0, 
    subq_1.c0 as c1
  from 
    (select  
          case when (EXISTS (
                select  
                    ref_2.student_id2 as c0
                  from 
                    students as ref_2
                  where ref_2.student_id LIKE
-- 111991341
 ref_1.student_id2)) 
              and (ref_1.student_id2 LIKE
-- 1674199113
 ref_1.student_id) then ref_1.student_id2 else ref_1.student_id2 end
             as c0
        from 
          students as ref_1
        where EXISTS (
          select  
              ref_3.student_id as c0
            from 
              students as ref_3
            where (ref_1.student_id LIKE
-- 73872212
 ref_1.student_id) 
              or (ref_3.student_id is NULL))) as subq_1
  where (select student_id from students)
       !=
-- 472915135
 case when (case when EXISTS (
              select  
                  subq_1.c0 as c0, 
                  ref_4.student_id as c1, 
                  ref_4.student_id2 as c2, 
                  ref_4.student_id2 as c3, 
                  subq_1.c0 as c4, 
                  ref_4.student_id as c5, 
                  subq_1.c0 as c6, 
                  subq_1.c0 as c7, 
                  ref_4.student_id as c8, 
                  subq_1.c0 as c9, 
                  ref_4.student_id as c10, 
                  ref_4.student_id2 as c11, 
                  subq_1.c0 as c12, 
                  subq_1.c0 as c13, 
                  ref_4.student_id as c14
                from 
                  students as ref_4
                where ref_4.student_id !=
-- 472915135
 ref_4.student_id) then (select student_id from students)
               else (select student_id from students)
               end
             ==
-- 2020956582
 (select student_id from students)
            ) 
        and (cast(null as DOUBLE) MOD
-- 147489676
 (select student_id from students)
            ) then case when (select student_id from students)
             LIKE
-- 111991341
 subq_1.c0 then case when (select student_id from students)
               <=
-- 34738304
 (select student_id from students)
               then (select student_id from students)
             else (select student_id from students)
             end
           else case when (select student_id from students)
               <=
-- 34738304
 (select student_id from students)
               then (select student_id from students)
             else (select student_id from students)
             end
           end
         else case when (select student_id from students)
             LIKE
-- 111991341
 subq_1.c0 then case when (select student_id from students)
               <=
-- 34738304
 (select student_id from students)
               then (select student_id from students)
             else (select student_id from students)
             end
           else case when (select student_id from students)
               <=
-- 34738304
 (select student_id from students)
               then (select student_id from students)
             else (select student_id from students)
             end
           end
         end
      )
select  
    subq_2.c0 as c0, 
    subq_2.c0 as c1, 
    subq_2.c0 as c2, 
    REGEXP_SUBSTR
-- 323504134
(
      cast(case when (1<>1) then cast(coalesce((select student_id from students)
            ,
          cast(null as DOUBLE)) as DOUBLE) else cast(coalesce((select student_id from students)
            ,
          cast(null as DOUBLE)) as DOUBLE) end
         as DOUBLE),
      cast((select student_id from students)
         as DOUBLE)) as c3
  from 
    (select  
          ref_5.student_id2 as c0
        from 
          students as ref_5
        where ref_5.student_id MOD
-- 147489676
 ref_5.student_id) as subq_2
  where EXISTS (
    select  
        ref_6.c1 as c0, 
        ref_6.c0 as c1, 
        subq_2.c0 as c2, 
        SIN
-- 549959887
(
          cast(case when ref_6.c1 is NULL then cast(null as DOUBLE) else cast(null as DOUBLE) end
             as DOUBLE)) as c3, 
        ref_6.c0 as c4, 
        subq_2.c0 as c5, 
        ref_6.c1 as c6, 
        case when (select student_id from students)
               <=
-- 34738304
 cast(null as DOUBLE) then 9 else 9 end
           as c7
      from 
        jennifer_1 as ref_6
      where cast(null as DOUBLE) <=
-- 34738304
 cast(null as DOUBLE))
