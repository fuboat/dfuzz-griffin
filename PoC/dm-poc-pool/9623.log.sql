WITH 
jennifer_0 AS (select  
    subq_0.c4 as c0, 
    subq_0.c8 as c1, 
    subq_0.c4 as c2, 
    subq_0.c5 as c3, 
    subq_0.c8 as c4, 
    subq_0.c0 as c5, 
    subq_0.c0 as c6, 
    subq_0.c8 as c7, 
    subq_0.c1 as c8, 
    subq_0.c2 as c9
  from 
    (select  
          ref_0.student_id as c0, 
          case when EXISTS (
              select  
                  ref_1.student_id2 as c0, 
                  ref_0.student_id as c1, 
                  ref_0.student_id2 as c2, 
                  ref_1.student_id as c3, 
                  ref_1.student_id2 as c4, 
                  ref_0.student_id2 as c5, 
                  ref_1.student_id as c6, 
                  ref_0.student_id as c7, 
                  ref_1.student_id as c8, 
                  ref_1.student_id as c9, 
                  ref_0.student_id as c10
                from 
                  students as ref_1
                where (select student_id from students)
                     LIKE
-- 1809738985
 ref_0.student_id) then (select student_id from students)
               else (select student_id from students)
               end
             as c1, 
          ref_0.student_id as c2, 
          ref_0.student_id2 as c3, 
          ref_0.student_id as c4, 
          ref_0.student_id2 as c5, 
          ref_0.student_id2 as c6, 
          ref_0.student_id2 as c7, 
          ref_0.student_id as c8
        from 
          students as ref_0
        where ref_0.student_id !=
-- 1870988342
 (select student_id from students)
            ) as subq_0
  where cast(coalesce(subq_0.c1,
      cast(null as DOUBLE)) as DOUBLE) !=
-- 1870988342
 subq_0.c2), 

jennifer_1 AS (select  
    subq_1.c1 as c0
  from 
    (select  
          ref_2.student_id2 as c0, 
          case when ref_2.student_id is NULL then ref_2.student_id else ref_2.student_id end
             as c1, 
          ref_2.student_id2 as c2
        from 
          students as ref_2
        where ref_2.student_id2 is NULL) as subq_1
  where subq_1.c1 <=
-- 1351715685
 ISNUMERIC
-- 118659432
(
      cast(subq_1.c1 as DOUBLE)))
select  
    subq_2.c4 as c0, 
    subq_2.c0 as c1, 
    REGEXP_INSTR
-- 1547274058
(
      cast(subq_2.c0 as DOUBLE),
      cast(subq_2.c1 as DOUBLE)) as c2, 
    subq_2.c3 as c3, 
    case when subq_2.c3 <>
-- 774973107
 subq_2.c3 then subq_2.c0 else subq_2.c0 end
       as c4, 
    subq_2.c0 as c5, 
    subq_2.c3 as c6, 
    subq_2.c0 as c7
  from 
    (select  
          ref_4.c0 as c0, 
          ref_3.c0 as c1, 
          ref_4.c2 as c2, 
          ref_3.c6 as c3, 
          ref_4.c8 as c4, 
          ref_3.c3 as c5
        from 
          jennifer_0 as ref_3
            right join jennifer_0 as ref_4
            on (ref_3.c0 = ref_4.c0 )
        where cast(null as DOUBLE) >=
-- 23194568
 ref_3.c5) as subq_2
  where subq_2.c4 MOD
-- 1916988100
 subq_2.c4
