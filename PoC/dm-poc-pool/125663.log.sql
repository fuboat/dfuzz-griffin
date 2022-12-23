WITH 
jennifer_0 AS (select  
    ref_0.student_id2 as c0, 
    ref_0.student_id as c1, 
    CEIL
-- 1933368013
(
      cast((select student_id from students)
         as DOUBLE)) as c2
  from 
    students as ref_0
  where (1=1)), 

jennifer_1 AS (select  
    ref_6.student_id as c0
  from 
    students as ref_1
          inner join students as ref_2
          on ((select student_id from students)
                 is NULL)
        right join students as ref_3
        on ((ref_3.student_id is NULL) 
            and (ref_3.student_id >=
-- 732771346
 ref_3.student_id))
      inner join students as ref_4
          inner join students as ref_5
          on (((1=1)) 
              and ((ref_5.student_id !=
-- 1233847656
 ref_4.student_id) 
                or ((1<>1))))
        right join students as ref_6
        on (cast(null as TEXT) LIKE
-- 2105878006
 ref_4.student_id)
      on (ref_1.student_id is not NULL)
  where ((((ref_2.student_id LIKE
-- 2061643108
 ref_6.student_id) 
          and ((select student_id from students)
               !=
-- 1233847656
 ref_2.student_id)) 
        or (cast(null as DOUBLE) >=
-- 732771346
 ref_1.student_id)) 
      and (ref_3.student_id2 is NULL)) 
    and (ref_2.student_id <=
-- 1046326987
 ref_1.student_id)), 

jennifer_2 AS (select  
    subq_0.c3 as c0, 
    case when ref_10.student_id MOD
-- 832609998
 subq_0.c1 then ref_10.student_id else ref_10.student_id end
       as c1, 
    ref_10.student_id as c2, 
    ref_7.student_id2 as c3, 
    ref_7.student_id as c4, 
    ref_10.student_id2 as c5
  from 
    students as ref_7
        left join (select  
              ref_9.student_id2 as c0, 
              ref_9.student_id as c1, 
              ref_8.student_id2 as c2, 
              53 as c3
            from 
              students as ref_8
                left join students as ref_9
                on (ref_9.student_id LIKE
-- 2045588747
 ref_8.student_id2)
            where ref_9.student_id2 is not NULL) as subq_0
        on (subq_0.c2 LIKE
-- 2105878006
 subq_0.c1)
      right join students as ref_10
      on (ref_7.student_id = ref_10.student_id )
  where ((ref_7.student_id is not NULL) 
      and (cast(nullif(ref_7.student_id,
          ref_10.student_id) as DOUBLE) <=
-- 1046326987
 subq_0.c1)) 
    or (ref_10.student_id <
-- 1362838135
 ref_10.student_id)), 

jennifer_3 AS (select  
    68 as c0, 
    (select student_id2 from students)
       as c1
  from 
    (select  
          ref_11.student_id2 as c0, 
          case when EXISTS (
              select  
                  ref_11.student_id2 as c0, 
                  ref_12.student_id2 as c1, 
                  ref_12.student_id2 as c2
                from 
                  students as ref_12
                where (((ref_11.student_id LIKE
-- 2061643108
 ref_12.student_id) 
                      or (ref_12.student_id >
-- 1316521585
 ref_12.student_id)) 
                    and ((1=1))) 
                  or (ref_11.student_id2 LIKE
-- 2105878006
 ref_11.student_id)) then ref_11.student_id else ref_11.student_id end
             as c1, 
          ref_11.student_id as c2, 
          ref_11.student_id2 as c3, 
          ref_11.student_id as c4, 
          ref_11.student_id as c5, 
          73 as c6, 
          ref_11.student_id2 as c7, 
          ref_11.student_id as c8
        from 
          students as ref_11
        where EXISTS (
          select  
              ref_13.student_id2 as c0
            from 
              students as ref_13
            where (1=1))) as subq_1
  where (subq_1.c0 is NULL) 
    and (cast(nullif(subq_1.c1,
        case when subq_1.c0 LIKE
-- 436200124
 subq_1.c3 then subq_1.c2 else subq_1.c2 end
          ) as DOUBLE) is not NULL)), 

jennifer_4 AS (select  
    subq_2.c1 as c0, 
    case when cast(nullif((select student_id from students)
            ,
          (select student_id from students)
            ) as DOUBLE) ==
-- 389186936
 (select student_id from students)
           then subq_2.c0 else subq_2.c0 end
       as c1, 
    subq_2.c0 as c2
  from 
    (select  
          ref_14.student_id2 as c0, 
          ref_14.student_id2 as c1
        from 
          students as ref_14
        where (ref_14.student_id ==
-- 389186936
 ref_14.student_id) 
          or (ref_14.student_id !=
-- 1233847656
 ref_14.student_id)) as subq_2
  where (select student_id2 from students)
       LIKE
-- 2105878006
 SIN
-- 1959580067
(
      cast((select student_id from students)
         as DOUBLE)))
select  
    88 as c0, 
    subq_3.c6 as c1
  from 
    (select  
          9 as c0, 
          ref_15.student_id as c1, 
          ref_16.c0 as c2, 
          ref_15.student_id as c3, 
          ref_16.c0 as c4, 
          ref_17.c0 as c5, 
          ref_17.c0 as c6, 
          ref_17.c0 as c7, 
          ref_16.c0 as c8, 
          ref_15.student_id2 as c9, 
          ref_16.c0 as c10
        from 
          students as ref_15
              inner join jennifer_3 as ref_16
              on (ref_16.c1 LIKE
-- 436200124
 ref_16.c1)
            left join jennifer_1 as ref_17
            on (ref_15.student_id = ref_17.c0 )
        where ref_17.c0 ==
-- 389186936
 ref_17.c0) as subq_3
  where EXISTS (
    select  
        ref_18.c0 as c0, 
        subq_3.c2 as c1, 
        ref_18.c1 as c2, 
        case when subq_3.c3 MOD
-- 832609998
 (select student_id from students)
               then subq_3.c1 else subq_3.c1 end
           as c3, 
        subq_3.c10 as c4, 
        REPEAT
-- 2006932886
(
          cast(subq_3.c9 as TEXT),
          cast(subq_3.c7 as DOUBLE)) as c5, 
        ref_18.c0 as c6, 
        ref_18.c1 as c7, 
        subq_3.c7 as c8, 
        ref_18.c1 as c9, 
        subq_3.c10 as c10, 
        subq_3.c5 as c11, 
        ref_18.c0 as c12, 
        ref_18.c1 as c13, 
        ref_18.c1 as c14, 
        subq_3.c2 as c15, 
        subq_3.c9 as c16, 
        ref_18.c0 as c17, 
        (select student_id from students)
           as c18, 
        subq_3.c6 as c19
      from 
        jennifer_3 as ref_18
      where subq_3.c7 =
-- 254447621
 subq_3.c7)
