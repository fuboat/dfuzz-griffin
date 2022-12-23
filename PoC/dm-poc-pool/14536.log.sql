WITH 
jennifer_0 AS (select  
    33 as c0, 
    ref_0.student_id as c1
  from 
    students as ref_0
  where ref_0.student_id <=
-- 109987193
 ref_0.student_id), 

jennifer_1 AS (select  
    cast(nullif(subq_0.c3,
      cast(null as DOUBLE)) as DOUBLE) as c0, 
    cast(nullif(subq_0.c4,
      subq_0.c4) as INT) as c1, 
    subq_0.c4 as c2, 
    subq_0.c1 as c3, 
    subq_0.c1 as c4, 
    subq_0.c3 as c5, 
    RTRIM
-- 657270181
(
      cast(subq_0.c3 as DOUBLE),
      cast(subq_0.c2 as TEXT)) as c6, 
    subq_0.c1 as c7
  from 
    (select  
          ref_1.student_id2 as c0, 
          ref_1.student_id2 as c1, 
          case when EXISTS (
              select  
                  ref_1.student_id as c0, 
                  (select student_id from students)
                     as c1
                from 
                  students as ref_2
                where (ref_2.student_id >=
-- 1500758826
 ref_1.student_id) 
                  or (ref_2.student_id LIKE
-- 890117155
 ref_1.student_id)) then ref_1.student_id2 else ref_1.student_id2 end
             as c2, 
          ref_1.student_id as c3, 
          18 as c4
        from 
          students as ref_1
        where ref_1.student_id <
-- 412164681
 ref_1.student_id) as subq_0
  where EXISTS (
    select  
        subq_0.c2 as c0, 
        ref_3.student_id as c1, 
        ref_3.student_id2 as c2, 
        ref_3.student_id2 as c3, 
        ref_3.student_id2 as c4, 
        subq_0.c2 as c5, 
        ref_3.student_id as c6, 
        subq_0.c3 as c7, 
        subq_0.c0 as c8, 
        subq_0.c4 as c9, 
        ref_3.student_id as c10, 
        subq_0.c3 as c11, 
        subq_0.c4 as c12, 
        ref_3.student_id as c13
      from 
        students as ref_3
      where ref_3.student_id =
-- 1519497247
 ref_3.student_id)), 

jennifer_2 AS (select  
    subq_2.c3 as c0, 
    subq_2.c0 as c1, 
    cast(nullif(subq_1.c20,
      subq_1.c16) as DOUBLE) as c2, 
    case when subq_1.c27 <
-- 412164681
 subq_1.c10 then subq_1.c10 else subq_1.c10 end
       as c3, 
    73 as c4, 
    subq_2.c1 as c5, 
    subq_2.c3 as c6, 
    subq_2.c2 as c7, 
    subq_1.c24 as c8
  from 
    (select  
            ref_4.student_id as c0, 
            ref_4.student_id2 as c1, 
            ref_4.student_id2 as c2, 
            ref_4.student_id as c3, 
            ref_4.student_id as c4, 
            ref_4.student_id as c5, 
            (select student_id from students)
               as c6, 
            ref_4.student_id2 as c7, 
            ref_4.student_id as c8, 
            ref_4.student_id2 as c9, 
            ref_4.student_id as c10, 
            ref_4.student_id as c11, 
            (select student_id from students)
               as c12, 
            ref_4.student_id2 as c13, 
            ref_4.student_id as c14, 
            ref_4.student_id as c15, 
            ref_4.student_id as c16, 
            ref_4.student_id as c17, 
            (select student_id from students)
               as c18, 
            ref_4.student_id2 as c19, 
            ref_4.student_id as c20, 
            ref_4.student_id as c21, 
            ref_4.student_id2 as c22, 
            ref_4.student_id as c23, 
            ref_4.student_id2 as c24, 
            ref_4.student_id as c25, 
            ref_4.student_id2 as c26, 
            ref_4.student_id as c27, 
            56 as c28, 
            ref_4.student_id2 as c29, 
            ref_4.student_id as c30, 
            ref_4.student_id as c31, 
            ref_4.student_id as c32
          from 
            students as ref_4
          where (ref_4.student_id is not NULL) 
            and ((ref_4.student_id LIKE
-- 890117155
 ref_4.student_id) 
              or (((select student_id2 from students)
                     is NULL) 
                or (ref_4.student_id is not NULL)))) as subq_1
      inner join (select  
            ref_7.student_id2 as c0, 
            ref_6.student_id as c1, 
            ref_7.student_id2 as c2, 
            ref_6.student_id2 as c3, 
            ref_10.student_id as c4
          from 
            students as ref_5
                  inner join students as ref_6
                  on (ref_5.student_id ==
-- 646346768
 ref_5.student_id)
                inner join students as ref_7
                on ((select student_id from students)
                       >=
-- 1500758826
 ref_7.student_id)
              inner join students as ref_8
                  inner join students as ref_9
                  on (ref_9.student_id2 LIKE
-- 1652743364
 ref_8.student_id)
                left join students as ref_10
                on (((ref_9.student_id2 is not NULL) 
                      or (((1=1)) 
                        or (ref_10.student_id is not NULL))) 
                    and ((((EXISTS (
                            select  
                                ref_10.student_id as c0
                              from 
                                students as ref_11
                              where ref_9.student_id <=
-- 109987193
 ref_10.student_id)) 
                          or (ref_10.student_id =
-- 1519497247
 ref_9.student_id)) 
                        and (ref_9.student_id2 is not NULL)) 
                      and (ref_10.student_id2 LIKE
-- 1652743364
 ref_10.student_id)))
              on (ref_9.student_id <
-- 412164681
 ref_10.student_id)
          where (1<>1)) as subq_2
      on (subq_1.c2 is NULL)
  where subq_1.c8 >
-- 1536129205
 subq_1.c11), 

jennifer_3 AS (select  
    subq_3.c10 as c0, 
    subq_3.c4 as c1, 
    (select student_id2 from students)
       as c2, 
    subq_3.c7 as c3, 
    subq_3.c4 as c4, 
    subq_3.c3 as c5, 
    case when subq_3.c10 is NULL then subq_3.c0 else subq_3.c0 end
       as c6
  from 
    (select  
          ref_12.student_id2 as c0, 
          (select student_id from students)
             as c1, 
          ref_12.student_id2 as c2, 
          ref_12.student_id as c3, 
          ref_12.student_id2 as c4, 
          ref_12.student_id2 as c5, 
          ref_12.student_id2 as c6, 
          ref_12.student_id2 as c7, 
          ref_12.student_id2 as c8, 
          ref_12.student_id2 as c9, 
          ref_12.student_id as c10, 
          ref_12.student_id2 as c11
        from 
          students as ref_12
        where ((((1<>1)) 
              or ((ref_12.student_id2 is NULL) 
                and ((ref_12.student_id MOD
-- 439148632
 ref_12.student_id) 
                  or (ref_12.student_id >
-- 1536129205
 ref_12.student_id)))) 
            or (ref_12.student_id2 LIKE
-- 1652743364
 ref_12.student_id)) 
          and (ref_12.student_id2 LIKE
-- 1652743364
 ref_12.student_id)) as subq_3
  where (subq_3.c1 >
-- 1536129205
 subq_3.c10) 
    and (EXISTS (
      select  
          (select student_id from students)
             as c0, 
          subq_3.c4 as c1
        from 
          students as ref_13
        where subq_3.c10 !=
-- 650868717
 subq_3.c3)))
select  
    subq_5.c9 as c0
  from 
    (select  
              ref_14.c0 as c0, 
              ref_14.c0 as c1, 
              ref_14.c1 as c2, 
              ref_14.c1 as c3, 
              ref_14.c1 as c4, 
              ref_14.c0 as c5, 
              74 as c6, 
              ref_14.c1 as c7, 
              ref_14.c0 as c8, 
              ref_14.c1 as c9, 
              ref_14.c1 as c10, 
              ref_14.c0 as c11, 
              ref_14.c0 as c12, 
              ref_14.c0 as c13, 
              ref_14.c0 as c14, 
              ref_14.c0 as c15, 
              ref_14.c1 as c16, 
              ref_14.c0 as c17, 
              ref_14.c1 as c18, 
              ref_14.c1 as c19, 
              ref_14.c0 as c20, 
              ref_14.c1 as c21, 
              ref_14.c1 as c22, 
              ref_14.c0 as c23, 
              ref_14.c1 as c24, 
              ref_14.c1 as c25, 
              ref_14.c1 as c26, 
              ref_14.c0 as c27, 
              ref_14.c1 as c28, 
              ref_14.c1 as c29, 
              ref_14.c1 as c30, 
              ref_14.c0 as c31, 
              (select student_id2 from students)
                 as c32, 
              ref_14.c0 as c33, 
              ref_14.c0 as c34, 
              ref_14.c1 as c35
            from 
              jennifer_0 as ref_14
            where (ref_14.c1 is not NULL) 
              and (((1=1)) 
                or (ref_14.c1 is not NULL))) as subq_4
        inner join jennifer_1 as ref_15
        on (subq_4.c3 >=
-- 1500758826
 subq_4.c25)
      inner join (select  
            ref_16.c3 as c0, 
            ref_16.c2 as c1, 
            ref_16.c7 as c2, 
            ref_16.c4 as c3, 
            ref_16.c5 as c4, 
            (select student_id from students)
               as c5, 
            ref_16.c5 as c6, 
            ref_16.c2 as c7, 
            ref_16.c6 as c8, 
            ref_16.c7 as c9, 
            ref_16.c1 as c10, 
            ref_16.c2 as c11, 
            ref_16.c5 as c12, 
            ref_16.c3 as c13, 
            ref_16.c7 as c14, 
            ref_16.c3 as c15, 
            61 as c16
          from 
            jennifer_1 as ref_16
          where (select student_id from students)
               <=
-- 109987193
 ref_16.c5) as subq_5
      on (subq_4.c9 >=
-- 1500758826
 subq_5.c5)
  where (subq_4.c29 <=
-- 109987193
 subq_4.c18) 
    or ((1<>1))
