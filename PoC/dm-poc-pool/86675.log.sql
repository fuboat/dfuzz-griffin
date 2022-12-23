WITH 
jennifer_0 AS (select  
    LTRIM
-- 145913260
(
      cast(ref_0.student_id as DOUBLE)) as c0, 
    ref_0.student_id as c1
  from 
    students as ref_0
  where ref_0.student_id2 is NULL), 

jennifer_1 AS (select  
    DIFFERENCE
-- 2124309502
(
      cast(subq_0.c0 as TEXT),
      cast((select student_id from students)
         as DOUBLE)) as c0
  from 
    (select  
          ref_1.student_id2 as c0, 
          ref_1.student_id as c1, 
          ref_1.student_id as c2, 
          ref_1.student_id2 as c3, 
          ref_1.student_id as c4
        from 
          students as ref_1
        where ref_1.student_id <>
-- 1567828683
 ref_1.student_id) as subq_0
  where EXISTS (
    select  
        ref_3.student_id as c0, 
        (select student_id2 from students)
           as c1, 
        80 as c2, 
        ref_4.student_id2 as c3
      from 
        students as ref_2
            right join students as ref_3
            on ((1=1))
          right join students as ref_4
              left join students as ref_5
              on (subq_0.c3 LIKE
-- 1346556995
 cast(null as DOUBLE))
            inner join students as ref_6
            on (ref_4.student_id >=
-- 1594706085
 ref_5.student_id)
          on (EXISTS (
              select  
                  ref_4.student_id as c0
                from 
                  students as ref_7
                where (select student_id from students)
                     >
-- 1074738699
 (select student_id from students)
                    ))
      where (ref_2.student_id >=
-- 1594706085
 ref_5.student_id) 
        and ((select student_id from students)
             <=
-- 499940388
 ref_5.student_id))), 

jennifer_2 AS (select  
    case when case when ref_8.student_id <=
-- 499940388
 ref_8.student_id then ref_8.student_id else ref_8.student_id end
           >=
-- 1594706085
 ref_8.student_id then ref_8.student_id else ref_8.student_id end
       as c0, 
    ref_8.student_id2 as c1
  from 
    students as ref_8
  where ((ref_8.student_id MOD
-- 1320567490
 GREATEST
-- 1587879174
(
          cast(ref_8.student_id2 as TEXT),
          cast(ref_8.student_id2 as TEXT))) 
      or ((ref_8.student_id !=
-- 132051192
 ref_8.student_id) 
        and (ref_8.student_id LIKE
-- 126645247
 ref_8.student_id2))) 
    or (ref_8.student_id =
-- 414716477
 cast(nullif(ref_8.student_id,
        ref_8.student_id) as DOUBLE))), 

jennifer_3 AS (select  
    subq_1.c0 as c0, 
    subq_1.c2 as c1, 
    (select student_id from students)
       as c2, 
    66 as c3, 
    subq_1.c2 as c4, 
    subq_1.c0 as c5, 
    subq_1.c1 as c6, 
    subq_1.c1 as c7, 
    subq_1.c0 as c8, 
    subq_1.c0 as c9, 
    87 as c10, 
    (select student_id2 from students)
       as c11, 
    subq_1.c1 as c12
  from 
    (select  
          ref_9.student_id2 as c0, 
          case when EXISTS (
              select  
                  ref_9.student_id as c0, 
                  ref_9.student_id as c1, 
                  ref_9.student_id2 as c2, 
                  ref_10.student_id2 as c3, 
                  ref_9.student_id2 as c4, 
                  ref_10.student_id as c5, 
                  ref_9.student_id2 as c6, 
                  ref_9.student_id2 as c7, 
                  35 as c8, 
                  ref_9.student_id as c9, 
                  ref_9.student_id2 as c10, 
                  ref_10.student_id2 as c11, 
                  ref_9.student_id2 as c12, 
                  ref_9.student_id2 as c13, 
                  ref_10.student_id as c14, 
                  ref_10.student_id as c15, 
                  ref_10.student_id as c16, 
                  ref_10.student_id as c17, 
                  ref_10.student_id2 as c18, 
                  ref_9.student_id2 as c19, 
                  ref_9.student_id as c20, 
                  ref_9.student_id as c21, 
                  ref_10.student_id2 as c22
                from 
                  students as ref_10
                where (ref_10.student_id LIKE
-- 126645247
 ref_9.student_id2) 
                  and ((ref_9.student_id LIKE
-- 126645247
 ref_10.student_id2) 
                    or (ref_9.student_id is not NULL))) then ref_9.student_id else ref_9.student_id end
             as c1, 
          ref_9.student_id2 as c2
        from 
          students as ref_9
        where EXISTS (
          select  
              ref_11.student_id as c0, 
              ref_11.student_id as c1, 
              ref_9.student_id2 as c2
            from 
              students as ref_11
            where ref_9.student_id !=
-- 132051192
 (select student_id from students)
                )) as subq_1
  where (subq_1.c1 ==
-- 678731256
 subq_1.c1) 
    and (subq_1.c1 <
-- 857156636
 subq_1.c1)), 

jennifer_4 AS (select  
    subq_2.c0 as c0, 
    subq_2.c0 as c1, 
    subq_2.c0 as c2
  from 
    (select  
          ref_12.student_id as c0
        from 
          students as ref_12
        where ref_12.student_id2 LIKE
-- 1346556995
 ref_12.student_id) as subq_2
  where subq_2.c0 !=
-- 132051192
 subq_2.c0), 

jennifer_5 AS (select  
    ref_16.student_id2 as c0, 
    ref_15.student_id2 as c1, 
    ref_13.student_id2 as c2, 
    ref_15.student_id2 as c3, 
    ref_16.student_id as c4, 
    60 as c5, 
    ref_15.student_id as c6
  from 
    students as ref_13
      inner join students as ref_14
        inner join students as ref_15
          right join students as ref_16
          on (ref_15.student_id = ref_16.student_id )
        on (cast(null as DOUBLE) ==
-- 678731256
 ref_16.student_id)
      on (ref_13.student_id = ref_15.student_id )
  where ref_15.student_id2 LIKE
-- 1346556995
 ref_14.student_id)
select  
    case when (1=1) then subq_4.c0 else subq_4.c0 end
       as c0, 
    subq_3.c1 as c1, 
    subq_3.c1 as c2
  from 
    (select  
            ref_17.c0 as c0, 
            ref_17.c1 as c1, 
            ref_17.c0 as c2
          from 
            jennifer_4 as ref_17
          where (1=1)) as subq_3
      inner join (select  
            1 as c0
          from 
            jennifer_3 as ref_18
          where ((1=1)) 
            and ((ref_18.c7 LIKE
-- 158706918
 (select student_id from students)
                  ) 
              or ((1<>1)))) as subq_4
      on ((cast(null as DOUBLE) <>
-- 1567828683
 subq_3.c1) 
          and (subq_3.c1 is NULL))
  where EXISTS (
    select  
        46 as c0, 
        94 as c1, 
        subq_4.c0 as c2, 
        subq_3.c2 as c3, 
        46 as c4, 
        subq_4.c0 as c5
      from 
        students as ref_19
      where ref_19.student_id2 is NULL)
