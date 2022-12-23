WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0, 
    case when (select student_id from students)
           MOD
-- 475697057
 (select student_id from students)
           then subq_0.c1 else subq_0.c1 end
       as c1, 
    subq_0.c1 as c2
  from 
    (select  
          case when EXISTS (
              select  
                  ref_0.student_id2 as c0, 
                  ref_1.student_id2 as c1, 
                  ref_0.student_id2 as c2, 
                  ref_0.student_id as c3, 
                  ref_1.student_id as c4, 
                  ref_0.student_id as c5, 
                  ref_2.student_id as c6, 
                  ref_2.student_id as c7, 
                  ref_2.student_id2 as c8, 
                  ref_0.student_id2 as c9, 
                  ref_1.student_id as c10, 
                  ref_1.student_id2 as c11, 
                  ref_0.student_id as c12, 
                  ref_1.student_id2 as c13, 
                  37 as c14
                from 
                  students as ref_2
                where ref_1.student_id2 LIKE
-- 1873193468
 ref_1.student_id2) then ref_0.student_id2 else ref_0.student_id2 end
             as c0, 
          ref_0.student_id2 as c1
        from 
          students as ref_0
            left join students as ref_1
            on (ref_0.student_id LIKE
-- 1786266877
 ref_0.student_id)
        where ref_0.student_id =
-- 233706126
 ref_0.student_id) as subq_0
  where EXISTS (
    select  
        subq_0.c0 as c0, 
        subq_0.c0 as c1, 
        cast(coalesce(subq_0.c0,
          ref_3.student_id2) as TEXT) as c2, 
        ref_3.student_id2 as c3, 
        ref_3.student_id2 as c4, 
        subq_0.c0 as c5, 
        (select student_id from students)
           as c6, 
        subq_0.c1 as c7, 
        ref_3.student_id as c8
      from 
        students as ref_3
      where subq_0.c0 LIKE
-- 1268601315
 (select student_id from students)
          ))
select  
    subq_1.c1 as c0
  from 
    jennifer_0 as ref_4
      inner join (select  
            ref_5.c2 as c0, 
            ref_5.c0 as c1, 
            ref_5.c1 as c2, 
            ref_5.c2 as c3
          from 
            jennifer_0 as ref_5
          where cast(null as DOUBLE) !=
-- 1189223059
 (select student_id from students)
              ) as subq_1
      on ((select student_id from students)
             is NULL)
  where ref_4.c0 is NULL
