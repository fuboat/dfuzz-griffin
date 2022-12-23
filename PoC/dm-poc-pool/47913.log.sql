WITH 
jennifer_0 AS (select  
    subq_0.c4 as c0
  from 
    (select  
          ref_0.student_id2 as c0, 
          ref_0.student_id as c1, 
          ref_0.student_id2 as c2, 
          case when (ref_0.student_id2 is NULL) 
              and ((ref_0.student_id <>
-- 1988699027
 ref_0.student_id) 
                or ((ref_0.student_id is NULL) 
                  and ((ref_0.student_id <=
-- 487602186
 ref_0.student_id) 
                    and ((ref_0.student_id is not NULL) 
                      and (EXISTS (
                        select  
                            ref_0.student_id as c0, 
                            ref_1.student_id2 as c1, 
                            ref_1.student_id2 as c2, 
                            ref_1.student_id as c3, 
                            ref_0.student_id as c4, 
                            64 as c5, 
                            ref_0.student_id as c6, 
                            ref_1.student_id as c7, 
                            ref_1.student_id as c8, 
                            ref_1.student_id as c9, 
                            (select student_id from students)
                               as c10, 
                            ref_1.student_id as c11
                          from 
                            students as ref_1
                          where (ref_1.student_id LIKE
-- 1786266877
 ref_1.student_id) 
                            or (ref_1.student_id2 LIKE
-- 1873193468
 ref_0.student_id2))))))) then ref_0.student_id else ref_0.student_id end
             as c3, 
          ref_0.student_id2 as c4, 
          ref_0.student_id2 as c5
        from 
          students as ref_0
        where (cast(null as DOUBLE) ==
-- 533593589
 ref_0.student_id) 
          or (ref_0.student_id2 LIKE
-- 1268601315
 ref_0.student_id)) as subq_0
  where subq_0.c3 MOD
-- 475697057
 subq_0.c3), 

jennifer_1 AS (select  
    subq_1.c5 as c0, 
    subq_1.c10 as c1, 
    subq_1.c4 as c2
  from 
    (select  
          ref_2.student_id as c0, 
          ref_2.student_id2 as c1, 
          ref_2.student_id2 as c2, 
          ref_2.student_id as c3, 
          ref_2.student_id2 as c4, 
          cast(coalesce(ref_2.student_id2,
            ref_2.student_id2) as TEXT) as c5, 
          ref_2.student_id as c6, 
          ref_2.student_id as c7, 
          ref_2.student_id as c8, 
          ref_2.student_id2 as c9, 
          ref_2.student_id as c10, 
          ref_2.student_id2 as c11, 
          ref_2.student_id as c12, 
          ref_2.student_id as c13, 
          ref_2.student_id2 as c14
        from 
          students as ref_2
        where ref_2.student_id is NULL) as subq_1
  where subq_1.c3 is NULL), 

jennifer_2 AS (select  
    ref_3.student_id2 as c0, 
    ref_3.student_id as c1, 
    ref_3.student_id as c2, 
    cast(nullif(ref_3.student_id2,
      TRIM
-- 1643465974
(
        cast(ref_3.student_id as DOUBLE))) as TEXT) as c3, 
    ref_3.student_id as c4
  from 
    students as ref_3
  where (ref_3.student_id2 LIKE
-- 1873193468
 SOUNDEX
-- 682679470
(
        cast(ref_3.student_id as DOUBLE))) 
    or (ref_3.student_id is NULL))
select  
    subq_2.c6 as c0
  from 
    (select  
            ref_4.student_id2 as c0, 
            ref_4.student_id2 as c1, 
            ref_4.student_id2 as c2, 
            ref_4.student_id as c3, 
            ref_4.student_id as c4, 
            ref_4.student_id2 as c5, 
            53 as c6, 
            ref_4.student_id as c7
          from 
            students as ref_4
          where ref_4.student_id2 LIKE
-- 1873193468
 (select student_id2 from students)
              ) as subq_2
      inner join students as ref_5
        left join jennifer_0 as ref_6
        on (ref_5.student_id <
-- 1807717081
 ref_5.student_id)
      on (subq_2.c3 ==
-- 533593589
 ref_5.student_id)
  where ref_6.c0 is not NULL
