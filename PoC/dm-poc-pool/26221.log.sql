WITH 
jennifer_0 AS (select  
    ref_1.student_id2 as c0, 
    ref_1.student_id as c1, 
    ref_3.student_id2 as c2, 
    (select student_id2 from students)
       as c3, 
    69 as c4, 
    ref_3.student_id2 as c5, 
    subq_0.c3 as c6
  from 
    (select  
              ref_0.student_id2 as c0, 
              ref_0.student_id as c1, 
              ref_0.student_id2 as c2, 
              ref_0.student_id as c3, 
              ref_0.student_id as c4, 
              (select student_id from students)
                 as c5
            from 
              students as ref_0
            where ref_0.student_id ==
-- 1031207394
 ref_0.student_id) as subq_0
        inner join students as ref_1
        on (subq_0.c3 MOD
-- 493886463
 subq_0.c4)
      inner join students as ref_2
        inner join students as ref_3
        on (ref_3.student_id =
-- 764851988
 ref_2.student_id)
      on (subq_0.c1 <=
-- 102524643
 subq_0.c3)
  where ref_1.student_id >
-- 306851320
 ref_2.student_id), 

jennifer_1 AS (select  
    ref_4.student_id as c0
  from 
    students as ref_4
  where (ref_4.student_id =
-- 764851988
 ref_4.student_id) 
    or (ref_4.student_id MOD
-- 493886463
 LOCATE
-- 1607500335
(
        cast(ref_4.student_id as DOUBLE),
        cast(ref_4.student_id as DOUBLE)))), 

jennifer_2 AS (select  
    subq_1.c7 as c0, 
    (select student_id2 from students)
       as c1, 
    ref_5.student_id2 as c2, 
    case when subq_1.c1 ==
-- 1031207394
 cast(null as DOUBLE) then subq_1.c2 else subq_1.c2 end
       as c3, 
    96 as c4, 
    subq_1.c0 as c5, 
    ref_6.student_id2 as c6, 
    subq_1.c2 as c7, 
    ROUND
-- 824722490
(
      cast(subq_1.c0 as TEXT),
      cast(subq_1.c6 as DOUBLE)) as c8, 
    ref_5.student_id as c9, 
    ref_6.student_id as c10, 
    (select student_id from students)
       as c11, 
    (select student_id2 from students)
       as c12, 
    case when (1<>1) then subq_1.c2 else subq_1.c2 end
       as c13, 
    subq_1.c6 as c14, 
    subq_1.c6 as c15, 
    (select student_id2 from students)
       as c16, 
    ref_5.student_id2 as c17
  from 
    students as ref_5
      right join students as ref_6
        inner join (select  
              ref_7.student_id2 as c0, 
              ref_7.student_id as c1, 
              ref_7.student_id2 as c2, 
              ref_7.student_id2 as c3, 
              ref_7.student_id as c4, 
              (select student_id2 from students)
                 as c5, 
              ref_7.student_id as c6, 
              ref_7.student_id2 as c7
            from 
              students as ref_7
            where ((15 is NULL) 
                and (((ref_7.student_id <
-- 700287639
 ref_7.student_id) 
                    and (EXISTS (
                      select  
                          ref_8.student_id as c0, 
                          ref_7.student_id2 as c1
                        from 
                          students as ref_8
                        where ref_7.student_id <>
-- 1764892438
 ref_8.student_id))) 
                  and (((82 is NULL) 
                      and (ref_7.student_id MOD
-- 493886463
 ref_7.student_id)) 
                    and ((1=1))))) 
              and (ref_7.student_id <
-- 700287639
 ref_7.student_id)) as subq_1
        on ((1=1))
      on (subq_1.c6 =
-- 764851988
 subq_1.c4)
  where (ref_6.student_id2 is NULL) 
    and (ref_5.student_id is NULL)), 

jennifer_3 AS (select  
    18 as c0
  from 
    (select  
          ref_9.student_id2 as c0, 
          ref_9.student_id2 as c1, 
          ref_9.student_id2 as c2, 
          ref_9.student_id2 as c3, 
          ref_9.student_id2 as c4, 
          45 as c5, 
          ref_9.student_id as c6, 
          ref_9.student_id2 as c7
        from 
          students as ref_9
        where ref_9.student_id =
-- 764851988
 ref_9.student_id) as subq_2
  where ((select student_id from students)
         MOD
-- 493886463
 subq_2.c6) 
    or ((subq_2.c6 !=
-- 464837581
 subq_2.c6) 
      or (((select student_id from students)
             LIKE
-- 1623804486
 subq_2.c7) 
        or ((subq_2.c6 LIKE
-- 2145854098
 subq_2.c6) 
          and ((EXISTS (
              select  
                  subq_2.c2 as c0, 
                  ref_10.student_id as c1
                from 
                  students as ref_10
                where subq_2.c6 <
-- 700287639
 subq_2.c6)) 
            or (subq_2.c6 LIKE
-- 2145854098
 (select student_id from students)
                )))))), 

jennifer_4 AS (select  
    subq_3.c6 as c0, 
    subq_3.c7 as c1, 
    subq_3.c3 as c2, 
    subq_3.c8 as c3, 
    subq_3.c0 as c4, 
    subq_3.c0 as c5, 
    subq_3.c3 as c6, 
    subq_3.c5 as c7, 
    subq_3.c4 as c8, 
    subq_3.c4 as c9, 
    subq_3.c2 as c10, 
    subq_3.c9 as c11, 
    subq_3.c9 as c12, 
    subq_3.c5 as c13
  from 
    (select  
          ref_11.student_id as c0, 
          ref_11.student_id2 as c1, 
          ref_11.student_id as c2, 
          ref_11.student_id as c3, 
          ref_11.student_id2 as c4, 
          ref_11.student_id2 as c5, 
          ref_11.student_id2 as c6, 
          ref_11.student_id2 as c7, 
          16 as c8, 
          case when (ref_11.student_id =
-- 764851988
 ref_11.student_id) 
              and (EXISTS (
                select  
                    ref_12.student_id as c0, 
                    ref_11.student_id2 as c1, 
                    ref_12.student_id2 as c2, 
                    ref_12.student_id as c3, 
                    ref_12.student_id as c4
                  from 
                    students as ref_12
                  where ((1<>1)) 
                    and (((1=1)) 
                      and (ref_11.student_id LIKE
-- 2145854098
 ref_11.student_id)))) then ref_11.student_id2 else ref_11.student_id2 end
             as c9
        from 
          students as ref_11
        where ref_11.student_id LIKE
-- 2145854098
 ref_11.student_id) as subq_3
  where EXISTS (
    select  
        subq_3.c1 as c0, 
        cast(coalesce(subq_3.c9,
          subq_3.c1) as TEXT) as c1, 
        subq_3.c0 as c2, 
        subq_3.c8 as c3, 
        ref_13.student_id as c4, 
        73 as c5, 
        ref_13.student_id as c6, 
        ref_13.student_id2 as c7
      from 
        students as ref_13
      where subq_3.c0 >=
-- 707184680
 subq_3.c2))
select  
    subq_4.c0 as c0, 
    subq_4.c0 as c1, 
    subq_5.c0 as c2, 
    subq_4.c2 as c3, 
    REGEXP_SUBSTR
-- 1064651899
(
      cast(cast(null as DOUBLE) as DOUBLE),
      cast(cast(null as DOUBLE) as DOUBLE)) as c4
  from 
    (select  
            ref_15.c3 as c0, 
            ref_15.c12 as c1, 
            ref_14.c2 as c2
          from 
            jennifer_0 as ref_14
              inner join jennifer_4 as ref_15
              on ((1=1))
          where ((ref_15.c4 ==
-- 1031207394
 ref_15.c2) 
              or ((ref_14.c1 is NULL) 
                or (ref_15.c10 <
-- 700287639
 ref_15.c2))) 
            or (EXISTS (
              select  
                  ref_15.c2 as c0, 
                  ref_15.c3 as c1, 
                  ref_15.c11 as c2, 
                  ref_15.c12 as c3, 
                  ref_16.c12 as c4, 
                  ref_16.c4 as c5, 
                  ref_14.c1 as c6, 
                  ref_14.c2 as c7, 
                  92 as c8, 
                  (select student_id2 from students)
                     as c9, 
                  ref_16.c1 as c10, 
                  ref_15.c3 as c11
                from 
                  jennifer_4 as ref_16
                where ((ref_16.c2 !=
-- 464837581
 ref_14.c6) 
                    or (((ref_16.c10 <=
-- 102524643
 ref_14.c6) 
                        or ((select student_id from students)
                             <=
-- 102524643
 ref_15.c2)) 
                      or ((1=1)))) 
                  and (ref_15.c2 =
-- 764851988
 ref_14.c6)))) as subq_4
      left join (select  
            ref_17.c5 as c0
          from 
            jennifer_2 as ref_17
          where (1<>1)) as subq_5
      on ((select student_id from students)
             <>
-- 1764892438
 cast(null as DOUBLE))
  where (select student_id from students)
       <
-- 700287639
 case when case when cast(null as DOUBLE) LIKE
-- 2145854098
 cast(null as DOUBLE) then cast(coalesce(cast(null as DOUBLE),
            cast(null as DOUBLE)) as DOUBLE) else cast(coalesce(cast(null as DOUBLE),
            cast(null as DOUBLE)) as DOUBLE) end
           MOD
-- 493886463
 (select student_id from students)
           then cast(null as DOUBLE) else cast(null as DOUBLE) end
      
