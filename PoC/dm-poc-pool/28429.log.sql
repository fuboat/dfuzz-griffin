WITH 
jennifer_0 AS (select  
    subq_0.c2 as c0, 
    subq_0.c0 as c1, 
    subq_0.c1 as c2, 
    cast(coalesce(subq_0.c3,
      subq_0.c1) as TEXT) as c3, 
    case when subq_0.c1 LIKE
-- 1916928191
 subq_0.c3 then subq_0.c3 else subq_0.c3 end
       as c4
  from 
    (select  
          ref_0.student_id as c0, 
          ref_0.student_id2 as c1, 
          ref_0.student_id as c2, 
          ref_0.student_id2 as c3, 
          ref_0.student_id2 as c4, 
          ref_0.student_id as c5
        from 
          students as ref_0
        where (1=1)) as subq_0
  where subq_0.c5 is NULL), 

jennifer_1 AS (select  
    subq_2.c0 as c0, 
    subq_2.c0 as c1, 
    subq_2.c0 as c2, 
    REGEXP_REPLACE
-- 1388103241
(
      cast(cast(null as TEXT) as TEXT),
      cast(subq_2.c0 as DOUBLE)) as c3, 
    subq_2.c0 as c4, 
    subq_2.c0 as c5, 
    subq_2.c0 as c6, 
    subq_2.c0 as c7, 
    subq_2.c0 as c8, 
    subq_2.c0 as c9, 
    subq_2.c0 as c10, 
    subq_2.c0 as c11, 
    subq_2.c0 as c12, 
    case when subq_2.c0 <=
-- 657129085
 cast(null as DOUBLE) then subq_2.c0 else subq_2.c0 end
       as c13
  from 
    (select  
          case when (EXISTS (
                select  
                    (select student_id from students)
                       as c0, 
                    subq_1.c4 as c1
                  from 
                    students as ref_2
                  where (subq_1.c1 <>
-- 335612604
 subq_1.c0) 
                    and (subq_1.c3 LIKE
-- 590721820
 (select student_id from students)
                        ))) 
              or ((1<>1)) then subq_1.c1 else subq_1.c1 end
             as c0
        from 
          (select  
                ref_1.student_id as c0, 
                ref_1.student_id as c1, 
                ref_1.student_id2 as c2, 
                ref_1.student_id as c3, 
                ref_1.student_id as c4, 
                ref_1.student_id2 as c5
              from 
                students as ref_1
              where ref_1.student_id ==
-- 1931101489
 ref_1.student_id) as subq_1
        where subq_1.c2 LIKE
-- 1916928191
 subq_1.c5) as subq_2
  where (subq_2.c0 !=
-- 593441089
 subq_2.c0) 
    or (subq_2.c0 <
-- 1533193837
 subq_2.c0)), 

jennifer_2 AS (select  
    ExtractValue
-- 998126997
(
      cast(ref_3.student_id2 as TEXT),
      cast(ref_3.student_id as DOUBLE)) as c0, 
    ref_3.student_id2 as c1, 
    case when ref_3.student_id ==
-- 1931101489
 ref_3.student_id then ref_3.student_id2 else ref_3.student_id2 end
       as c2, 
    ref_3.student_id2 as c3
  from 
    students as ref_3
  where ref_3.student_id2 LIKE
-- 1916928191
 cast(null as TEXT)), 

jennifer_3 AS (select  
    subq_3.c5 as c0, 
    subq_3.c4 as c1, 
    subq_3.c12 as c2, 
    subq_3.c3 as c3, 
    3 as c4
  from 
    (select  
          ref_4.student_id2 as c0, 
          ref_4.student_id2 as c1, 
          ref_4.student_id as c2, 
          ref_4.student_id2 as c3, 
          ref_4.student_id as c4, 
          12 as c5, 
          ref_4.student_id as c6, 
          ref_4.student_id2 as c7, 
          ref_4.student_id as c8, 
          ref_4.student_id as c9, 
          (select student_id from students)
             as c10, 
          ref_4.student_id2 as c11, 
          ref_4.student_id as c12
        from 
          students as ref_4
        where ref_4.student_id LIKE
-- 1647190800
 ref_4.student_id2) as subq_3
  where subq_3.c2 <=
-- 657129085
 subq_3.c9)
select  
    ref_5.c12 as c0, 
    ref_5.c3 as c1, 
    subq_4.c0 as c2
  from 
    jennifer_1 as ref_5
      left join (select  
            ref_6.c5 as c0
          from 
            jennifer_1 as ref_6
          where ((ref_6.c10 !=
-- 593441089
 (select student_id from students)
                  ) 
              or (ref_6.c12 <>
-- 335612604
 ref_6.c0)) 
            and (ref_6.c4 =
-- 965234660
 (select student_id from students)
                )) as subq_4
      on (ref_5.c10 !=
-- 593441089
 ref_5.c0)
  where (ref_5.c13 =
-- 965234660
 ref_5.c6) 
    and ((1<>1))
