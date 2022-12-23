WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c1 as c1, 
    subq_0.c2 as c2, 
    subq_0.c0 as c3, 
    subq_0.c1 as c4, 
    subq_0.c1 as c5, 
    subq_0.c1 as c6, 
    subq_0.c1 as c7, 
    subq_0.c1 as c8, 
    subq_0.c0 as c9
  from 
    (select  
          ref_2.student_id2 as c0, 
          ref_4.student_id as c1, 
          case when EXISTS (
              select  
                  ref_4.student_id2 as c0, 
                  ref_4.student_id2 as c1, 
                  ref_0.student_id as c2, 
                  ref_3.student_id2 as c3, 
                  ref_2.student_id as c4, 
                  ref_1.student_id2 as c5, 
                  ref_1.student_id2 as c6, 
                  ref_0.student_id2 as c7
                from 
                  students as ref_5
                where cast(null as DOUBLE) LIKE
-- 316880017
 ref_3.student_id) then ref_4.student_id2 else ref_4.student_id2 end
             as c2
        from 
          students as ref_0
            right join students as ref_1
              right join students as ref_2
                right join students as ref_3
                  left join students as ref_4
                  on (ref_4.student_id <
-- 1390583223
 ref_3.student_id)
                on (cast(null as TEXT) LIKE
-- 203429128
 ref_3.student_id)
              on ((1=1))
            on ((ref_3.student_id is not NULL) 
                or (ref_0.student_id2 LIKE
-- 203429128
 ref_4.student_id))
        where ref_1.student_id >=
-- 426765221
 ref_2.student_id) as subq_0
  where (((subq_0.c1 is not NULL) 
        and (EXISTS (
          select  
              (select student_id2 from students)
                 as c0, 
              ref_6.student_id as c1, 
              ref_6.student_id2 as c2, 
              (select student_id from students)
                 as c3, 
              ref_6.student_id as c4, 
              subq_0.c2 as c5, 
              ref_6.student_id2 as c6, 
              subq_0.c0 as c7, 
              subq_0.c2 as c8, 
              subq_0.c0 as c9, 
              ref_6.student_id2 as c10, 
              (select student_id from students)
                 as c11, 
              subq_0.c2 as c12, 
              27 as c13, 
              subq_0.c1 as c14, 
              ref_6.student_id as c15, 
              ref_6.student_id2 as c16, 
              subq_0.c0 as c17, 
              ref_6.student_id as c18, 
              ref_6.student_id as c19, 
              ref_6.student_id as c20, 
              subq_0.c2 as c21, 
              ref_6.student_id as c22
            from 
              students as ref_6
            where ref_6.student_id2 is not NULL))) 
      or (subq_0.c1 >=
-- 426765221
 subq_0.c1)) 
    or ((subq_0.c1 is not NULL) 
      and (subq_0.c0 LIKE
-- 203429128
 subq_0.c1))), 

jennifer_1 AS (select  
    subq_1.c1 as c0, 
    case when subq_1.c0 <
-- 1390583223
 subq_1.c0 then subq_1.c1 else subq_1.c1 end
       as c1, 
    ref_8.student_id2 as c2, 
    cast(coalesce(subq_1.c1,
      subq_1.c1) as TEXT) as c3
  from 
    (select  
            ref_7.student_id as c0, 
            ref_7.student_id2 as c1
          from 
            students as ref_7
          where ref_7.student_id <
-- 1390583223
 ref_7.student_id) as subq_1
      left join students as ref_8
      on ((ref_8.student_id <>
-- 612991719
 subq_1.c0) 
          and (ref_8.student_id MOD
-- 900529168
 ref_8.student_id))
  where ref_8.student_id >=
-- 426765221
 case when subq_1.c0 LIKE
-- 1318484696
 subq_1.c1 then subq_1.c0 else subq_1.c0 end
      ), 

jennifer_2 AS (select  
    subq_2.c1 as c0, 
    subq_2.c1 as c1, 
    case when subq_2.c2 >=
-- 426765221
 subq_2.c2 then SOUNDEX
-- 1682522757
(
        cast(subq_2.c3 as TEXT)) else SOUNDEX
-- 1682522757
(
        cast(subq_2.c3 as TEXT)) end
       as c2, 
    subq_2.c2 as c3, 
    subq_2.c2 as c4
  from 
    (select  
          ref_9.student_id as c0, 
          ref_9.student_id2 as c1, 
          ref_9.student_id as c2, 
          ref_9.student_id2 as c3
        from 
          students as ref_9
        where (ref_9.student_id LIKE
-- 316880017
 ref_9.student_id) 
          or (EXISTS (
            select  
                ref_9.student_id2 as c0, 
                ref_10.student_id2 as c1, 
                ref_9.student_id as c2, 
                ref_9.student_id2 as c3, 
                (select student_id2 from students)
                   as c4
              from 
                students as ref_10
              where ref_10.student_id ==
-- 599967501
 ref_10.student_id))) as subq_2
  where (subq_2.c1 LIKE
-- 1199346827
 subq_2.c1) 
    and (UPPER
-- 1600773440
(
        cast(LENGTH
-- 2057444165
(
          cast(subq_2.c1 as TEXT)) as DOUBLE)) LIKE
-- 1318484696
 subq_2.c1)), 

jennifer_3 AS (select  
    case when (1=1) then ref_11.student_id2 else ref_11.student_id2 end
       as c0, 
    ref_11.student_id as c1, 
    LTRIM
-- 2108103443
(
      cast(ref_11.student_id2 as TEXT)) as c2, 
    ref_11.student_id as c3, 
    UNHEX
-- 569515339
(
      cast(ref_11.student_id as DOUBLE)) as c4, 
    case when (ref_11.student_id2 LIKE
-- 1199346827
 ref_11.student_id2) 
        or ((select student_id from students)
             is NULL) then ref_11.student_id else ref_11.student_id end
       as c5
  from 
    students as ref_11
  where ref_11.student_id2 is not NULL)
select  
    subq_3.c4 as c0, 
    subq_3.c5 as c1, 
    subq_3.c0 as c2, 
    ref_12.c2 as c3, 
    ref_12.c0 as c4
  from 
    jennifer_1 as ref_12
      inner join (select  
            ref_14.student_id as c0, 
            ref_13.c2 as c1, 
            ref_14.student_id as c2, 
            ref_14.student_id as c3, 
            (select student_id from students)
               as c4, 
            ref_13.c1 as c5, 
            ref_13.c8 as c6, 
            ref_13.c2 as c7, 
            ref_14.student_id as c8, 
            ref_14.student_id as c9, 
            ref_14.student_id as c10, 
            73 as c11
          from 
            jennifer_0 as ref_13
              inner join students as ref_14
              on (ref_13.c7 !=
-- 1003424864
 ref_13.c5)
          where ref_14.student_id !=
-- 1003424864
 ref_13.c4) as subq_3
      on (ref_12.c2 is not NULL)
  where subq_3.c6 ==
-- 599967501
 subq_3.c9
