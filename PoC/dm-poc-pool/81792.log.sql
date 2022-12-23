WITH 
jennifer_0 AS (select  
    88 as c0, 
    subq_0.c0 as c1, 
    subq_0.c0 as c2, 
    subq_0.c0 as c3, 
    subq_0.c2 as c4, 
    subq_0.c0 as c5, 
    ABS
-- 219994425
(
      cast(cast(null as DOUBLE) as DOUBLE)) as c6, 
    subq_0.c3 as c7, 
    case when (subq_0.c1 LIKE
-- 2131058752
 subq_0.c1) 
        and (((select student_id from students)
               LIKE
-- 1623804486
 subq_0.c3) 
          or (subq_0.c3 LIKE
-- 2131058752
 subq_0.c2)) then subq_0.c3 else subq_0.c3 end
       as c8, 
    LPAD
-- 81458260
(
      cast(subq_0.c2 as TEXT),
      cast(cast(null as DOUBLE) as DOUBLE)) as c9, 
    subq_0.c2 as c10
  from 
    (select  
          16 as c0, 
          ref_0.student_id2 as c1, 
          case when EXISTS (
              select  
                  ref_0.student_id as c0, 
                  ref_1.student_id2 as c1, 
                  ref_1.student_id2 as c2, 
                  96 as c3, 
                  ref_1.student_id2 as c4, 
                  ref_0.student_id2 as c5, 
                  ref_1.student_id2 as c6, 
                  72 as c7, 
                  ref_1.student_id as c8, 
                  ref_1.student_id as c9
                from 
                  students as ref_1
                where ref_0.student_id2 LIKE
-- 110993018
 ref_1.student_id) then ref_0.student_id2 else ref_0.student_id2 end
             as c2, 
          ref_0.student_id2 as c3
        from 
          students as ref_0
        where ref_0.student_id <>
-- 1764892438
 ref_0.student_id) as subq_0
  where (select student_id from students)
       =
-- 764851988
 cast(coalesce(cast(null as DOUBLE),
      case when (cast(null as DOUBLE) <=
-- 102524643
 cast(null as DOUBLE)) 
          or (((select student_id from students)
                 !=
-- 464837581
 cast(null as DOUBLE)) 
            or (subq_0.c0 is NULL)) then cast(nullif(case when EXISTS (
              select  
                  subq_0.c1 as c0, 
                  ref_2.student_id as c1, 
                  subq_0.c2 as c2
                from 
                  students as ref_2
                where cast(null as DOUBLE) >=
-- 707184680
 ref_2.student_id) then cast(null as DOUBLE) else cast(null as DOUBLE) end
            ,
          (select student_id from students)
            ) as DOUBLE) else cast(nullif(case when EXISTS (
              select  
                  subq_0.c1 as c0, 
                  ref_2.student_id as c1, 
                  subq_0.c2 as c2
                from 
                  students as ref_2
                where cast(null as DOUBLE) >=
-- 707184680
 ref_2.student_id) then cast(null as DOUBLE) else cast(null as DOUBLE) end
            ,
          (select student_id from students)
            ) as DOUBLE) end
        ) as DOUBLE)), 

jennifer_1 AS (select  
    ref_3.student_id as c0, 
    ref_3.student_id as c1, 
    (select student_id from students)
       as c2
  from 
    students as ref_3
  where LTRIM
-- 284665220
(
      cast(ref_3.student_id as DOUBLE)) <
-- 700287639
 ref_3.student_id), 

jennifer_2 AS (select  
    cast(coalesce(subq_1.c1,
      subq_1.c1) as TEXT) as c0
  from 
    (select  
          cast(coalesce(ref_4.student_id,
            ref_4.student_id) as DOUBLE) as c0, 
          ref_4.student_id2 as c1, 
          ref_4.student_id as c2, 
          ref_4.student_id as c3, 
          ref_4.student_id as c4, 
          ref_4.student_id as c5
        from 
          students as ref_4
        where (1<>1)) as subq_1
  where subq_1.c1 is not NULL)
select  
    34 as c0
  from 
    (select  
            ref_5.c2 as c0
          from 
            jennifer_1 as ref_5
              right join students as ref_6
              on (ref_6.student_id2 is not NULL)
          where (EXISTS (
              select  
                  ref_6.student_id as c0
                from 
                  students as ref_7
                where ((ref_5.c0 <=
-- 102524643
 ref_7.student_id) 
                    or ((ref_5.c1 is NULL) 
                      and ((1=1)))) 
                  and ((select student_id from students)
                       is NULL))) 
            and (((ref_6.student_id2 is NULL) 
                or (ref_5.c2 MOD
-- 493886463
 ref_5.c1)) 
              or (ref_5.c0 >=
-- 707184680
 ref_5.c0))) as subq_2
      inner join jennifer_0 as ref_8
          right join jennifer_0 as ref_9
            right join students as ref_10
                inner join students as ref_11
                on ((ref_10.student_id >=
-- 707184680
 ref_10.student_id) 
                    and (ref_11.student_id LIKE
-- 1623804486
 ref_10.student_id2))
              right join jennifer_2 as ref_12
                inner join jennifer_1 as ref_13
                  left join students as ref_14
                  on (ref_13.c0 is NULL)
                on (ref_13.c0 is NULL)
              on (ref_13.c2 LIKE
-- 2145854098
 ref_11.student_id)
            on (((ref_11.student_id is not NULL) 
                  and (ref_11.student_id LIKE
-- 1623804486
 ref_9.c9)) 
                or (ref_10.student_id >
-- 306851320
 ref_11.student_id))
          on ((ref_13.c0 =
-- 764851988
 ref_10.student_id) 
              and (cast(null as TEXT) LIKE
-- 110993018
 cast(null as DOUBLE)))
        inner join (select  
              ref_15.student_id as c0, 
              ref_15.student_id as c1
            from 
              students as ref_15
            where ref_15.student_id LIKE
-- 1623804486
 ref_15.student_id2) as subq_3
        on (ref_10.student_id MOD
-- 493886463
 ref_11.student_id)
      on (((ref_11.student_id2 is NULL) 
            or ((1<>1))) 
          or (ref_8.c9 LIKE
-- 110993018
 ref_14.student_id))
  where ref_9.c3 is not NULL
