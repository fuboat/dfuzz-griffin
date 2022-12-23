WITH 
jennifer_0 AS (select  
    GREATEST
-- 898886739
(
      cast(ref_2.student_id as DOUBLE),
      cast(ref_2.student_id as DOUBLE)) as c0, 
    ref_2.student_id as c1, 
    subq_0.c0 as c2, 
    ref_2.student_id as c3, 
    subq_0.c1 as c4, 
    subq_0.c1 as c5, 
    ref_2.student_id2 as c6, 
    case when (ref_2.student_id ==
-- 504988477
 ref_2.student_id) 
        or (ref_2.student_id MOD
-- 924283863
 ref_2.student_id) then ref_2.student_id2 else ref_2.student_id2 end
       as c7, 
    case when cast(coalesce(ref_2.student_id,
          ref_2.student_id) as DOUBLE) >=
-- 1276329111
 ref_2.student_id then ref_2.student_id else ref_2.student_id end
       as c8, 
    ref_2.student_id2 as c9, 
    subq_0.c0 as c10, 
    ref_2.student_id as c11, 
    subq_0.c1 as c12, 
    subq_0.c1 as c13, 
    subq_0.c0 as c14
  from 
    (select  
            (select student_id2 from students)
               as c0, 
            ref_0.student_id2 as c1
          from 
            students as ref_0
          where EXISTS (
            select  
                ref_0.student_id as c0, 
                ref_1.student_id as c1, 
                (select student_id from students)
                   as c2, 
                ref_0.student_id2 as c3
              from 
                students as ref_1
              where (ref_0.student_id <=
-- 382166561
 cast(null as DOUBLE)) 
                and (ref_0.student_id <>
-- 807864887
 ref_0.student_id))) as subq_0
      right join students as ref_2
      on ((ref_2.student_id LIKE
-- 143553198
 subq_0.c0) 
          and (ref_2.student_id ==
-- 504988477
 ref_2.student_id))
  where ref_2.student_id !=
-- 164868157
 ref_2.student_id), 

jennifer_1 AS (select  
    case when case when (subq_1.c2 is NULL) 
            or (EXISTS (
              select  
                  subq_1.c1 as c0
                from 
                  students as ref_5
                where ((select student_id from students)
                       !=
-- 164868157
 subq_1.c2) 
                  or (subq_1.c1 ==
-- 504988477
 subq_1.c2))) then (select student_id2 from students)
             else (select student_id2 from students)
             end
           LIKE
-- 768465395
 cast(null as TEXT) then subq_1.c0 else subq_1.c0 end
       as c0, 
    subq_1.c1 as c1, 
    (select student_id2 from students)
       as c2, 
    subq_1.c2 as c3, 
    case when (subq_1.c0 is not NULL) 
        or (subq_1.c2 >
-- 1097701428
 subq_1.c2) then subq_1.c2 else subq_1.c2 end
       as c4, 
    subq_1.c0 as c5, 
    subq_1.c0 as c6, 
    case when subq_1.c1 is not NULL then subq_1.c1 else subq_1.c1 end
       as c7, 
    LTRIM
-- 320147669
(
      cast(subq_1.c1 as DOUBLE),
      cast(SUBSTR
-- 336156485
(
        cast(case when (subq_1.c0 is NULL) 
            and ((subq_1.c2 !=
-- 164868157
 subq_1.c2) 
              and (subq_1.c2 LIKE
-- 143553198
 cast(null as TEXT))) then cast(coalesce((select student_id2 from students)
              ,
            (select student_id2 from students)
              ) as TEXT) else cast(coalesce((select student_id2 from students)
              ,
            (select student_id2 from students)
              ) as TEXT) end
           as TEXT),
        cast(subq_1.c2 as DOUBLE)) as TEXT)) as c8, 
    subq_1.c1 as c9, 
    subq_1.c0 as c10, 
    subq_1.c1 as c11, 
    subq_1.c2 as c12
  from 
    (select  
          33 as c0, 
          ref_3.student_id as c1, 
          case when EXISTS (
              select  
                  ref_3.student_id2 as c0, 
                  ref_3.student_id2 as c1, 
                  ref_4.student_id2 as c2, 
                  ref_4.student_id2 as c3, 
                  ref_3.student_id2 as c4
                from 
                  students as ref_4
                where ((((select student_id from students)
                           <>
-- 807864887
 ref_3.student_id) 
                      and (((select student_id from students)
                             LIKE
-- 1594867367
 cast(null as DOUBLE)) 
                        and (ref_4.student_id LIKE
-- 1594867367
 ref_3.student_id))) 
                    and ((select student_id2 from students)
                         is not NULL)) 
                  and ((1=1))) then ref_3.student_id else ref_3.student_id end
             as c2
        from 
          students as ref_3
        where (ref_3.student_id >
-- 1097701428
 ref_3.student_id) 
          and (ref_3.student_id =
-- 1283156863
 ref_3.student_id)) as subq_1
  where EXISTS (
    select  
        subq_2.c2 as c0, 
        ref_6.student_id as c1, 
        subq_1.c2 as c2, 
        ref_6.student_id2 as c3
      from 
        students as ref_6
          right join (select  
                subq_1.c0 as c0, 
                (select student_id from students)
                   as c1, 
                subq_1.c0 as c2, 
                ref_7.student_id as c3, 
                subq_1.c1 as c4
              from 
                students as ref_7
              where (1<>1)) as subq_2
          on ((subq_1.c2 !=
-- 164868157
 subq_1.c2) 
              or (subq_2.c1 is NULL))
      where subq_2.c2 is NULL))
select  
    subq_3.c0 as c0, 
    IDENT_SEED
-- 797363394
(
      cast(ref_8.student_id as DOUBLE)) as c1, 
    subq_3.c0 as c2, 
    ref_11.c3 as c3
  from 
    students as ref_8
          inner join jennifer_0 as ref_9
          on ((1<>1))
        inner join (select  
              ref_10.student_id as c0, 
              (select student_id2 from students)
                 as c1
            from 
              students as ref_10
            where (ref_10.student_id2 LIKE
-- 1516882010
 cast(null as DOUBLE)) 
              and ((1=1))) as subq_3
        on ((ref_8.student_id MOD
-- 924283863
 ref_9.c3) 
            and (subq_3.c0 ==
-- 504988477
 ref_9.c3))
      inner join jennifer_0 as ref_11
        right join jennifer_0 as ref_12
        on ((((1<>1)) 
              and (ref_11.c11 LIKE
-- 143553198
 ref_11.c13)) 
            and (EXISTS (
              select  
                  ref_11.c3 as c0
                from 
                  jennifer_1 as ref_13
                where (1<>1))))
      on (ref_12.c8 =
-- 1283156863
 ref_11.c8)
  where cast(nullif(ref_8.student_id,
      ref_11.c1) as DOUBLE) LIKE
-- 143553198
 ref_12.c14
