WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1, 
    subq_0.c0 as c2, 
    subq_0.c0 as c3, 
    ROUND
-- 2112619604
(
      cast(cast(coalesce(LEAST
-- 1881356391
(
          cast((select student_id2 from students)
             as TEXT),
          cast(subq_0.c0 as DOUBLE)),
        case when subq_0.c0 >
-- 90564922
 subq_0.c0 then cast(coalesce((select student_id2 from students)
              ,
            (select student_id2 from students)
              ) as TEXT) else cast(coalesce((select student_id2 from students)
              ,
            (select student_id2 from students)
              ) as TEXT) end
          ) as TEXT) as TEXT),
      cast(cast(null as TEXT) as TEXT)) as c4, 
    subq_0.c0 as c5, 
    subq_0.c0 as c6
  from 
    (select  
          case when EXISTS (
              select  
                  ref_0.student_id2 as c0, 
                  ref_1.student_id as c1
                from 
                  students as ref_1
                where ref_0.student_id2 LIKE
-- 1268601315
 ref_0.student_id) then ref_0.student_id else ref_0.student_id end
             as c0
        from 
          students as ref_0
        where ((ref_0.student_id <=
-- 487602186
 ref_0.student_id) 
            or ((1<>1))) 
          and (ref_0.student_id LIKE
-- 1786266877
 ref_0.student_id)) as subq_0
  where subq_0.c0 <>
-- 1988699027
 ROUND
-- 63878539
(
      cast(subq_0.c0 as DOUBLE),
      cast(subq_0.c0 as DOUBLE)))
select  
    ref_2.c4 as c0, 
    ref_2.c4 as c1, 
    ref_4.c0 as c2
  from 
    jennifer_0 as ref_2
        inner join students as ref_3
        on (ref_2.c1 = ref_3.student_id )
      inner join jennifer_0 as ref_4
      on (ref_2.c5 <>
-- 1988699027
 ref_4.c3)
  where ref_4.c6 <=
-- 487602186
 ref_4.c6
