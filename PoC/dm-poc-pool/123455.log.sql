WITH 
jennifer_0 AS (select  
    ref_0.student_id as c0
  from 
    students as ref_0
  where (EXISTS (
      select  
          ref_2.student_id2 as c0, 
          ref_1.student_id as c1, 
          ref_0.student_id as c2, 
          ref_1.student_id2 as c3, 
          ref_0.student_id as c4, 
          ref_1.student_id as c5, 
          ref_3.student_id as c6
        from 
          students as ref_1
              left join students as ref_2
                inner join students as ref_3
                  right join students as ref_4
                  on ((1=1))
                on (ref_2.student_id = ref_4.student_id )
              on (ref_0.student_id2 LIKE
-- 780157723
 ref_3.student_id)
            left join students as ref_5
            on (ref_3.student_id = ref_5.student_id )
        where ref_3.student_id LIKE
-- 139373295
 ref_2.student_id)) 
    and ((ref_0.student_id >=
-- 1743906909
 ref_0.student_id) 
      and (ref_0.student_id !=
-- 1739824806
 ref_0.student_id))), 

jennifer_1 AS (select  
    ref_6.student_id2 as c0, 
    (select student_id from students)
       as c1, 
    ref_6.student_id2 as c2, 
    (select student_id from students)
       as c3, 
    ref_6.student_id as c4, 
    ref_6.student_id as c5
  from 
    students as ref_6
  where ((select student_id from students)
         MOD
-- 141290804
 cast(null as DOUBLE)) 
    or (cast(null as DOUBLE) >
-- 1226673520
 ref_6.student_id)), 

jennifer_2 AS (select  
    ref_7.student_id as c0, 
    ref_7.student_id2 as c1, 
    ref_7.student_id2 as c2, 
    ref_7.student_id as c3
  from 
    students as ref_7
  where case when (1<>1) then (select student_id from students)
         else (select student_id from students)
         end
       >=
-- 1743906909
 cast(null as DOUBLE)), 

jennifer_3 AS (select  
    ref_10.student_id2 as c0, 
    ref_8.student_id2 as c1, 
    ref_10.student_id2 as c2, 
    SUBSTR
-- 1386628015
(
      cast(ref_8.student_id2 as TEXT)) as c3, 
    ref_9.student_id as c4, 
    ref_11.student_id2 as c5, 
    ref_11.student_id as c6, 
    ref_12.student_id2 as c7, 
    ref_11.student_id2 as c8, 
    ref_10.student_id as c9, 
    REGEXP_REPLACE
-- 1567545392
(
      cast(ref_12.student_id as DOUBLE),
      cast(ref_9.student_id2 as TEXT)) as c10, 
    ref_11.student_id as c11, 
    ref_12.student_id as c12, 
    case when ref_9.student_id <
-- 1295020645
 ref_9.student_id then ref_9.student_id2 else ref_9.student_id2 end
       as c13
  from 
    students as ref_8
          left join students as ref_9
          on ((ref_8.student_id is not NULL) 
              or ((select student_id from students)
                   LIKE
-- 1151209592
 ref_9.student_id2))
        right join students as ref_10
          inner join students as ref_11
          on (ref_10.student_id <=
-- 670641527
 (select student_id from students)
                )
        on (ref_11.student_id is not NULL)
      inner join students as ref_12
      on (ref_12.student_id <=
-- 670641527
 ref_11.student_id)
  where ((ref_12.student_id2 is not NULL) 
      or (ref_9.student_id <
-- 1295020645
 (select student_id from students)
          )) 
    or ((ref_9.student_id =
-- 121806221
 ref_10.student_id) 
      and (ref_9.student_id >
-- 1226673520
 case when (1<>1) then ref_9.student_id else ref_9.student_id end
          ))), 

jennifer_4 AS (select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1, 
    cast(coalesce(subq_0.c0,
      subq_0.c0) as TEXT) as c2, 
    subq_0.c0 as c3, 
    subq_0.c0 as c4, 
    subq_0.c0 as c5, 
    subq_0.c0 as c6, 
    subq_0.c0 as c7, 
    subq_0.c0 as c8, 
    subq_0.c0 as c9, 
    subq_0.c0 as c10, 
    subq_0.c0 as c11, 
    subq_0.c0 as c12, 
    subq_0.c0 as c13, 
    subq_0.c0 as c14, 
    subq_0.c0 as c15, 
    30 as c16, 
    subq_0.c0 as c17, 
    subq_0.c0 as c18
  from 
    (select  
          case when EXISTS (
              select  
                  ref_14.student_id2 as c0
                from 
                  students as ref_14
                where (select student_id from students)
                     LIKE
-- 139373295
 ref_14.student_id) then ref_13.student_id2 else ref_13.student_id2 end
             as c0
        from 
          students as ref_13
        where ref_13.student_id =
-- 121806221
 ref_13.student_id) as subq_0
  where EXISTS (
    select  
        ref_15.student_id2 as c0, 
        ref_15.student_id2 as c1, 
        subq_0.c0 as c2, 
        ref_15.student_id as c3, 
        subq_0.c0 as c4, 
        subq_0.c0 as c5
      from 
        students as ref_15
      where ref_15.student_id <=
-- 670641527
 ref_15.student_id))
select  
    subq_3.c2 as c0
  from 
    (select  
              ref_16.c0 as c0, 
              ref_16.c0 as c1, 
              ref_16.c0 as c2, 
              (select student_id from students)
                 as c3
            from 
              jennifer_0 as ref_16
            where (ref_16.c0 MOD
-- 141290804
 ref_16.c0) 
              or ((select student_id2 from students)
                   LIKE
-- 711596411
 cast(null as TEXT))) as subq_1
        left join (select  
                ref_17.c18 as c0, 
                ref_17.c17 as c1, 
                ref_17.c18 as c2, 
                ref_17.c17 as c3, 
                (select student_id2 from students)
                   as c4, 
                ref_17.c10 as c5, 
                ref_17.c7 as c6
              from 
                jennifer_4 as ref_17
              where (ref_17.c4 LIKE
-- 780157723
 cast(null as DOUBLE)) 
                or ((cast(null as DOUBLE) <
-- 1295020645
 (select student_id from students)
                      ) 
                  or (cast(null as DOUBLE) LIKE
-- 139373295
 (select student_id from students)
                      ))) as subq_2
          inner join (select  
                ref_18.student_id2 as c0, 
                ref_18.student_id2 as c1, 
                ref_18.student_id2 as c2
              from 
                students as ref_18
              where ref_18.student_id >
-- 1226673520
 cast(null as DOUBLE)) as subq_3
          on (((select student_id from students)
                   !=
-- 1739824806
 cast(null as DOUBLE)) 
              and ((1<>1)))
        on (cast(null as DOUBLE) <=
-- 670641527
 subq_1.c2)
      left join students as ref_19
      on (subq_1.c1 >=
-- 1743906909
 subq_1.c3)
  where (1<>1)
