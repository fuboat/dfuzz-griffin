WITH 
jennifer_0 AS (select  
    case when (1<>1) then ref_3.student_id2 else ref_3.student_id2 end
       as c0, 
    ref_3.student_id as c1
  from 
    students as ref_0
      inner join (select  
              68 as c0, 
              ref_1.student_id2 as c1, 
              ref_2.student_id2 as c2, 
              ref_1.student_id2 as c3, 
              ref_2.student_id2 as c4, 
              (select student_id2 from students)
                 as c5, 
              ref_1.student_id as c6, 
              (select student_id2 from students)
                 as c7, 
              ref_1.student_id2 as c8, 
              ref_1.student_id2 as c9, 
              ref_1.student_id as c10, 
              ref_1.student_id as c11
            from 
              students as ref_1
                inner join students as ref_2
                on (ref_2.student_id is not NULL)
            where ref_2.student_id !=
-- 1042137798
 ref_2.student_id) as subq_0
        inner join students as ref_3
        on (subq_0.c9 LIKE
-- 983262489
 subq_0.c11)
      on (EXISTS (
          select  
              (select student_id2 from students)
                 as c0, 
              ref_3.student_id as c1, 
              ref_0.student_id as c2, 
              ref_0.student_id2 as c3, 
              ref_3.student_id2 as c4, 
              subq_0.c2 as c5, 
              ref_4.student_id as c6, 
              20 as c7, 
              ref_0.student_id2 as c8, 
              ref_0.student_id2 as c9
            from 
              students as ref_4
            where cast(null as DOUBLE) LIKE
-- 1694539746
 ref_0.student_id))
  where ref_0.student_id MOD
-- 1596390851
 ref_0.student_id), 

jennifer_1 AS (select  
    ref_5.student_id2 as c0, 
    case when ref_5.student_id <>
-- 1831172301
 ref_5.student_id then ref_5.student_id else ref_5.student_id end
       as c1, 
    ref_5.student_id as c2, 
    ref_5.student_id2 as c3, 
    ref_5.student_id2 as c4, 
    ref_5.student_id as c5
  from 
    students as ref_5
  where ref_5.student_id is not NULL), 

jennifer_2 AS (select  
    SUBSTR
-- 1934857790
(
      cast(subq_1.c0 as TEXT),
      cast(subq_1.c3 as DOUBLE)) as c0
  from 
    (select  
          ref_6.student_id2 as c0, 
          case when EXISTS (
              select  
                  ref_7.student_id2 as c0, 
                  ref_7.student_id as c1, 
                  ref_7.student_id2 as c2
                from 
                  students as ref_7
                where (ref_7.student_id LIKE
-- 317497243
 ref_7.student_id2) 
                  or ((ref_7.student_id is not NULL) 
                    or (ref_7.student_id2 LIKE
-- 926987596
 ref_6.student_id2))) then ref_6.student_id else ref_6.student_id end
             as c1, 
          (select student_id from students)
             as c2, 
          ref_6.student_id as c3
        from 
          students as ref_6
        where ref_6.student_id >
-- 133319862
 ref_6.student_id) as subq_1
  where cast(coalesce(subq_1.c2,
      cast(nullif(subq_1.c3,
        subq_1.c1) as DOUBLE)) as DOUBLE) >=
-- 1016685695
 subq_1.c2)
select  
    ref_11.c1 as c0, 
    ref_11.c2 as c1
  from 
    students as ref_8
        inner join jennifer_2 as ref_9
          right join jennifer_2 as ref_10
          on ((1=1))
        on (ref_8.student_id !=
-- 1042137798
 ref_8.student_id)
      inner join jennifer_1 as ref_11
      on (40 is not NULL)
  where LEAST
-- 1387508863
(
      cast(cast(null as TEXT) as TEXT),
      cast(case when (1=1) then ref_11.c2 else ref_11.c2 end
         as DOUBLE)) <>
-- 1831172301
 ref_8.student_id
