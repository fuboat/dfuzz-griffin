WITH 
jennifer_0 AS (select  
    subq_0.c2 as c0
  from 
    (select  
          cast(nullif(ref_0.student_id,
            ref_0.student_id) as DOUBLE) as c0, 
          case when EXISTS (
              select  
                  ref_0.student_id as c0, 
                  ref_0.student_id as c1
                from 
                  students as ref_1
                where (ref_1.student_id LIKE
-- 64317458
 ref_1.student_id) 
                  or (ref_0.student_id >=
-- 817482649
 ref_0.student_id)) then ref_0.student_id else ref_0.student_id end
             as c1, 
          ref_0.student_id as c2
        from 
          students as ref_0
        where ref_0.student_id LIKE
-- 64317458
 ref_0.student_id) as subq_0
  where cast(coalesce(subq_0.c1,
      case when (1<>1) then subq_0.c0 else subq_0.c0 end
        ) as DOUBLE) !=
-- 1665676898
 subq_0.c1), 

jennifer_1 AS (select  
    case when subq_1.c3 <
-- 1123716509
 subq_1.c0 then subq_1.c2 else subq_1.c2 end
       as c0, 
    subq_1.c1 as c1, 
    subq_1.c1 as c2, 
    subq_1.c2 as c3, 
    subq_1.c3 as c4, 
    subq_1.c2 as c5, 
    subq_1.c0 as c6, 
    (select student_id from students)
       as c7, 
    subq_1.c2 as c8, 
    subq_1.c2 as c9, 
    subq_1.c2 as c10, 
    subq_1.c0 as c11, 
    subq_1.c3 as c12
  from 
    (select  
          ref_2.student_id as c0, 
          ref_2.student_id as c1, 
          ref_2.student_id as c2, 
          ref_2.student_id as c3
        from 
          students as ref_2
        where ref_2.student_id >
-- 1845299958
 ref_2.student_id) as subq_1
  where subq_1.c3 <
-- 1123716509
 cast(coalesce(subq_1.c1,
      subq_1.c1) as DOUBLE))
select  
    subq_2.c21 as c0, 
    ref_4.student_id as c1, 
    ref_4.student_id as c2, 
    ref_3.student_id as c3
  from 
    students as ref_3
        left join students as ref_4
        on ((1=1))
      right join (select  
            ref_6.c0 as c0, 
            (select student_id from students)
               as c1, 
            ref_6.c0 as c2, 
            ref_6.c0 as c3, 
            ref_6.c0 as c4, 
            ref_5.c0 as c5, 
            ref_6.c0 as c6, 
            ref_6.c0 as c7, 
            ref_6.c0 as c8, 
            ref_6.c0 as c9, 
            ref_6.c0 as c10, 
            58 as c11, 
            ref_6.c0 as c12, 
            ref_6.c0 as c13, 
            42 as c14, 
            ref_6.c0 as c15, 
            ref_5.c0 as c16, 
            ref_6.c0 as c17, 
            ref_6.c0 as c18, 
            ref_6.c0 as c19, 
            ref_5.c0 as c20, 
            ref_6.c0 as c21, 
            ref_6.c0 as c22, 
            ref_6.c0 as c23, 
            ref_5.c0 as c24, 
            ref_6.c0 as c25, 
            ref_6.c0 as c26, 
            ref_6.c0 as c27, 
            ref_6.c0 as c28
          from 
            jennifer_0 as ref_5
              right join jennifer_0 as ref_6
              on ((1=1))
          where ref_6.c0 <
-- 1123716509
 ref_6.c0) as subq_2
      on (ref_4.student_id = subq_2.c0 )
  where subq_2.c12 >
-- 1845299958
 ref_4.student_id
