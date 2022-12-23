WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1, 
    subq_0.c0 as c2, 
    subq_0.c0 as c3, 
    subq_0.c0 as c4, 
    subq_0.c0 as c5, 
    case when subq_0.c0 !=
-- 1870988342
 subq_0.c0 then subq_0.c0 else subq_0.c0 end
       as c6, 
    subq_0.c0 as c7
  from 
    (select  
          case when EXISTS (
              select  
                  ref_1.student_id as c0, 
                  ref_1.student_id2 as c1
                from 
                  students as ref_1
                where ref_0.student_id2 LIKE
-- 2074518912
 ref_1.student_id) then ref_0.student_id else ref_0.student_id end
             as c0
        from 
          students as ref_0
        where ((ref_0.student_id LIKE
-- 1809738985
 ref_0.student_id) 
            and (EXISTS (
              select  
                  ref_0.student_id as c0, 
                  ref_0.student_id2 as c1, 
                  ref_0.student_id2 as c2, 
                  ref_2.student_id2 as c3, 
                  ref_2.student_id2 as c4, 
                  ref_0.student_id as c5, 
                  ref_0.student_id2 as c6, 
                  ref_0.student_id2 as c7, 
                  ref_2.student_id as c8, 
                  ref_2.student_id as c9, 
                  ref_2.student_id as c10
                from 
                  students as ref_2
                where ref_2.student_id ==
-- 959881789
 ref_0.student_id))) 
          and (13 is not NULL)) as subq_0
  where (subq_0.c0 !=
-- 1870988342
 subq_0.c0) 
    and ((((select student_id from students)
             >
-- 1129656473
 subq_0.c0) 
        or ((subq_0.c0 <
-- 830053655
 subq_0.c0) 
          or (EXISTS (
            select  
                ref_3.student_id2 as c0, 
                subq_0.c0 as c1, 
                ref_3.student_id2 as c2, 
                ref_3.student_id2 as c3, 
                ref_3.student_id2 as c4, 
                ref_3.student_id2 as c5, 
                subq_0.c0 as c6, 
                ref_3.student_id2 as c7, 
                ref_3.student_id as c8, 
                (select student_id from students)
                   as c9, 
                ref_3.student_id as c10, 
                69 as c11, 
                ref_3.student_id2 as c12, 
                ref_3.student_id2 as c13, 
                subq_0.c0 as c14, 
                subq_0.c0 as c15, 
                ref_3.student_id as c16
              from 
                students as ref_3
              where ref_3.student_id is not NULL)))) 
      or (subq_0.c0 MOD
-- 1916988100
 subq_0.c0)))
select  
    (select student_id2 from students)
       as c0, 
    ref_7.c0 as c1, 
    ref_7.c7 as c2, 
    subq_1.c0 as c3, 
    subq_1.c0 as c4, 
    ref_8.student_id as c5, 
    subq_1.c0 as c6
  from 
    (select  
            ref_4.student_id as c0, 
            ref_4.student_id as c1, 
            ref_5.student_id as c2
          from 
            students as ref_4
              left join students as ref_5
              on ((1<>1))
          where ((select student_id from students)
                 <
-- 830053655
 ref_4.student_id) 
            and (ref_4.student_id LIKE
-- 1809738985
 ref_4.student_id)) as subq_1
      right join jennifer_0 as ref_6
        inner join jennifer_0 as ref_7
          left join students as ref_8
          on (ref_7.c2 is not NULL)
        on ((ref_7.c7 >=
-- 23194568
 ref_7.c6) 
            and (ref_7.c2 =
-- 1260047436
 (select student_id from students)
                ))
      on (subq_1.c0 = ref_7.c0 )
  where cast(nullif(ref_6.c5,
      (select student_id from students)
        ) as DOUBLE) ==
-- 959881789
 subq_1.c0
