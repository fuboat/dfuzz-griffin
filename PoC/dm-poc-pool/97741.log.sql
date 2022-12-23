WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0, 
    subq_0.c0 as c1
  from 
    (select  
          ref_0.student_id as c0, 
          case when EXISTS (
              select  
                  ref_1.student_id2 as c0, 
                  (select student_id2 from students)
                     as c1, 
                  ref_0.student_id as c2
                from 
                  students as ref_2
                where ref_2.student_id LIKE
-- 1623804486
 ref_2.student_id2) then ref_1.student_id else ref_1.student_id end
             as c1, 
          ref_1.student_id2 as c2, 
          case when cast(null as DOUBLE) !=
-- 464837581
 ref_1.student_id then ref_0.student_id2 else ref_0.student_id2 end
             as c3, 
          ref_1.student_id2 as c4, 
          82 as c5, 
          ref_0.student_id as c6, 
          50 as c7, 
          ref_0.student_id as c8
        from 
          students as ref_0
            inner join students as ref_1
            on (ref_0.student_id is not NULL)
        where (select student_id from students)
             =
-- 764851988
 ref_1.student_id) as subq_0
  where case when (subq_0.c0 LIKE
-- 2145854098
 subq_0.c0) 
        or (subq_0.c8 is NULL) then cast(nullif(subq_0.c1,
        subq_0.c6) as DOUBLE) else cast(nullif(subq_0.c1,
        subq_0.c6) as DOUBLE) end
       =
-- 764851988
 subq_0.c8)
select  
    subq_1.c1 as c0, 
    subq_1.c7 as c1, 
    (select student_id2 from students)
       as c2
  from 
    (select  
          ref_3.c0 as c0, 
          (select student_id2 from students)
             as c1, 
          ref_3.c0 as c2, 
          ref_4.c1 as c3, 
          ref_3.c0 as c4, 
          ref_3.c0 as c5, 
          ref_4.c0 as c6, 
          ref_3.c0 as c7, 
          ref_3.c0 as c8, 
          ref_4.c0 as c9
        from 
          jennifer_0 as ref_3
            inner join jennifer_0 as ref_4
            on (ref_3.c0 <
-- 700287639
 ref_4.c1)
        where ref_4.c1 is NULL) as subq_1
  where (cast(coalesce((select student_id from students)
          ,
        subq_1.c4) as DOUBLE) ==
-- 1031207394
 case when cast(null as DOUBLE) <=
-- 102524643
 subq_1.c0 then subq_1.c2 else subq_1.c2 end
        ) 
    and (EXISTS (
      select  
          12 as c0, 
          ref_5.student_id2 as c1, 
          subq_1.c5 as c2
        from 
          students as ref_5
        where (subq_1.c0 <>
-- 1764892438
 subq_1.c0) 
          or (subq_1.c8 LIKE
-- 1623804486
 ref_5.student_id2)))
