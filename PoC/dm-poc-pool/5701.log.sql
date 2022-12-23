WITH 
jennifer_0 AS (select  
    subq_0.c2 as c0, 
    subq_0.c3 as c1
  from 
    (select  
          case when (1=1) then ref_0.student_id2 else ref_0.student_id2 end
             as c0, 
          ref_1.student_id2 as c1, 
          case when EXISTS (
              select  
                  ref_1.student_id2 as c0, 
                  ref_0.student_id as c1, 
                  ref_0.student_id as c2, 
                  ref_0.student_id2 as c3, 
                  ref_0.student_id as c4, 
                  ref_2.student_id as c5, 
                  (select student_id from students)
                     as c6, 
                  ref_1.student_id2 as c7, 
                  ref_0.student_id2 as c8
                from 
                  students as ref_2
                where ref_0.student_id2 LIKE
-- 150389463
 ref_2.student_id) then ref_0.student_id else ref_0.student_id end
             as c2, 
          ref_1.student_id as c3
        from 
          students as ref_0
            left join students as ref_1
            on (ref_1.student_id <=
-- 973793538
 ref_1.student_id)
        where ref_0.student_id !=
-- 932616119
 ref_1.student_id) as subq_0
  where EXISTS (
    select  
        subq_0.c2 as c0, 
        ref_3.student_id2 as c1, 
        subq_0.c2 as c2
      from 
        students as ref_3
      where ref_3.student_id MOD
-- 1800736888
 subq_0.c2)), 

jennifer_1 AS (select  
    subq_1.c0 as c0, 
    REPEAT
-- 53623491
(
      cast(subq_1.c0 as DOUBLE),
      cast(subq_1.c0 as DOUBLE)) as c1, 
    subq_1.c0 as c2, 
    subq_1.c0 as c3, 
    subq_1.c0 as c4, 
    FIELD
-- 1140524160
(
      cast(RTRIM
-- 100151417
(
        cast(cast(null as TEXT) as TEXT),
        cast(subq_1.c0 as DOUBLE)) as TEXT),
      cast(subq_1.c0 as DOUBLE)) as c5, 
    subq_1.c0 as c6, 
    REGEXP_INSTR
-- 15941357
(
      cast(subq_1.c0 as DOUBLE),
      cast(subq_1.c0 as DOUBLE)) as c7, 
    case when (subq_1.c0 <=
-- 973793538
 subq_1.c0) 
        or (subq_1.c0 LIKE
-- 634373567
 subq_1.c0) then subq_1.c0 else subq_1.c0 end
       as c8, 
    subq_1.c0 as c9, 
    subq_1.c0 as c10, 
    subq_1.c0 as c11, 
    17 as c12, 
    subq_1.c0 as c13, 
    case when (subq_1.c0 LIKE
-- 634373567
 subq_1.c0) 
        or (subq_1.c0 >=
-- 439008592
 subq_1.c0) then subq_1.c0 else subq_1.c0 end
       as c14, 
    case when subq_1.c0 >
-- 1754399667
 subq_1.c0 then subq_1.c0 else subq_1.c0 end
       as c15
  from 
    (select  
          ref_4.student_id as c0
        from 
          students as ref_4
        where (1<>1)) as subq_1
  where ((((subq_1.c0 <>
-- 1524216848
 subq_1.c0) 
          and (subq_1.c0 >=
-- 439008592
 subq_1.c0)) 
        or (subq_1.c0 is not NULL)) 
      and (subq_1.c0 is not NULL)) 
    and (subq_1.c0 MOD
-- 1800736888
 subq_1.c0))
select  
    case when subq_2.c0 is not NULL then subq_2.c0 else subq_2.c0 end
       as c0, 
    subq_2.c0 as c1, 
    subq_2.c0 as c2, 
    subq_2.c0 as c3, 
    (select student_id from students)
       as c4, 
    subq_2.c0 as c5
  from 
    (select  
          ref_5.c13 as c0
        from 
          jennifer_1 as ref_5
            inner join jennifer_0 as ref_6
            on (ref_5.c2 !=
-- 932616119
 ref_5.c15)
        where ref_5.c15 LIKE
-- 634373567
 ref_5.c5) as subq_2
  where ((subq_2.c0 is NULL) 
      and ((subq_2.c0 is NULL) 
        or (subq_2.c0 ==
-- 1330178743
 subq_2.c0))) 
    or (subq_2.c0 >
-- 1754399667
 subq_2.c0)
