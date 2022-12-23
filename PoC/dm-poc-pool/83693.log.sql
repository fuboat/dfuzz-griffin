WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1, 
    subq_0.c0 as c2, 
    case when subq_0.c0 >=
-- 1651459982
 subq_0.c0 then TAN
-- 1021960659
(
        cast(subq_0.c0 as DOUBLE)) else TAN
-- 1021960659
(
        cast(subq_0.c0 as DOUBLE)) end
       as c3, 
    NULLIF
-- 846828456
(
      cast(subq_0.c0 as DOUBLE),
      cast(cast(nullif(case when (((subq_0.c0 <
-- 196630913
 subq_0.c0) 
                or (EXISTS (
                  select  
                      subq_0.c0 as c0
                    from 
                      students as ref_2
                    where ref_2.student_id <>
-- 1376041088
 subq_0.c0))) 
              and (subq_0.c0 =
-- 594730749
 subq_0.c0)) 
            and (subq_0.c0 =
-- 594730749
 subq_0.c0) then subq_0.c0 else subq_0.c0 end
          ,
        subq_0.c0) as DOUBLE) as DOUBLE)) as c4, 
    subq_0.c0 as c5, 
    79 as c6
  from 
    (select  
          case when EXISTS (
              select  
                  ref_1.student_id2 as c0, 
                  ref_1.student_id2 as c1
                from 
                  students as ref_1
                where ref_1.student_id2 LIKE
-- 1179796690
 ref_1.student_id) then ref_0.student_id else ref_0.student_id end
             as c0
        from 
          students as ref_0
        where (ref_0.student_id =
-- 594730749
 ref_0.student_id) 
          or ((ref_0.student_id ==
-- 832828032
 ref_0.student_id) 
            or (ref_0.student_id is NULL))) as subq_0
  where (subq_0.c0 LIKE
-- 1982050228
 case when subq_0.c0 <
-- 196630913
 subq_0.c0 then subq_0.c0 else subq_0.c0 end
        ) 
    and (subq_0.c0 LIKE
-- 1982050228
 subq_0.c0)), 

jennifer_1 AS (select  
    ref_3.student_id2 as c0, 
    ref_3.student_id2 as c1, 
    ref_3.student_id2 as c2, 
    ref_3.student_id as c3, 
    ref_3.student_id as c4, 
    ref_3.student_id as c5, 
    ref_3.student_id as c6, 
    cast(coalesce(ref_3.student_id2,
      ref_3.student_id2) as TEXT) as c7, 
    ref_3.student_id as c8, 
    ref_3.student_id2 as c9
  from 
    students as ref_3
  where ref_3.student_id <>
-- 1376041088
 ref_3.student_id)
select  
    case when subq_1.c2 >=
-- 1651459982
 subq_1.c0 then subq_1.c4 else subq_1.c4 end
       as c0, 
    subq_1.c1 as c1
  from 
    (select  
          (select student_id from students)
             as c0, 
          ref_7.c3 as c1, 
          ref_4.student_id as c2, 
          ref_4.student_id2 as c3, 
          ref_5.c3 as c4, 
          ref_7.c4 as c5
        from 
          students as ref_4
              right join jennifer_1 as ref_5
              on (((ref_5.c4 MOD
-- 129209936
 ref_5.c3) 
                    or ((1=1))) 
                  or (ref_5.c8 =
-- 594730749
 ref_5.c8))
            inner join jennifer_0 as ref_6
              right join jennifer_0 as ref_7
              on (((1=1)) 
                  and (ref_7.c6 is NULL))
            on ((ref_5.c4 >
-- 1511648237
 cast(null as DOUBLE)) 
                and (ref_4.student_id2 is not NULL))
        where ref_5.c8 MOD
-- 129209936
 ref_7.c0) as subq_1
  where subq_1.c2 is not NULL
