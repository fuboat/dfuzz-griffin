WITH 
jennifer_0 AS (select  
    ref_5.student_id as c0, 
    ref_5.student_id as c1, 
    case when ((1<>1)) 
        and ((((subq_0.c6 >
-- 1107070460
 subq_0.c7) 
              or ((select student_id2 from students)
                   LIKE
-- 1619729692
 ref_4.student_id)) 
            and (subq_0.c7 ==
-- 647694017
 ref_4.student_id)) 
          or (ref_5.student_id <
-- 833061270
 subq_0.c1)) then ref_3.student_id else ref_3.student_id end
       as c2, 
    case when subq_0.c6 ==
-- 647694017
 subq_0.c6 then ref_3.student_id2 else ref_3.student_id2 end
       as c3, 
    ref_5.student_id as c4, 
    subq_0.c3 as c5, 
    subq_0.c8 as c6, 
    subq_0.c2 as c7, 
    ref_2.student_id2 as c8, 
    cast(coalesce(ref_2.student_id,
      subq_0.c7) as DOUBLE) as c9, 
    ref_4.student_id2 as c10, 
    subq_0.c8 as c11, 
    ref_5.student_id as c12, 
    (select student_id2 from students)
       as c13, 
    ref_5.student_id as c14, 
    ref_3.student_id2 as c15, 
    ref_5.student_id as c16, 
    ref_2.student_id2 as c17, 
    ref_5.student_id2 as c18, 
    ref_2.student_id2 as c19, 
    ref_4.student_id as c20
  from 
    (select  
              79 as c0, 
              ref_0.student_id as c1, 
              ref_1.student_id2 as c2, 
              ref_0.student_id as c3, 
              ref_0.student_id2 as c4, 
              ref_1.student_id2 as c5, 
              ref_0.student_id as c6, 
              ref_1.student_id as c7, 
              ref_1.student_id2 as c8
            from 
              students as ref_0
                left join students as ref_1
                on (ref_1.student_id ==
-- 647694017
 ref_0.student_id)
            where (ref_0.student_id !=
-- 1491014205
 ref_0.student_id) 
              or ((1<>1))) as subq_0
        inner join students as ref_2
          inner join students as ref_3
            inner join students as ref_4
            on ((1<>1))
          on (ref_3.student_id2 LIKE
-- 1619729692
 ref_2.student_id)
        on (ref_4.student_id <>
-- 1249000013
 ref_4.student_id)
      left join students as ref_5
      on (subq_0.c3 !=
-- 1491014205
 subq_0.c6)
  where cast(null as DOUBLE) >
-- 1107070460
 ref_2.student_id), 

jennifer_1 AS (select  
    subq_1.c1 as c0, 
    case when (1<>1) then SUBSTR
-- 41764581
(
        cast(cast(null as TEXT) as TEXT)) else SUBSTR
-- 41764581
(
        cast(cast(null as TEXT) as TEXT)) end
       as c1, 
    9 as c2, 
    subq_1.c1 as c3, 
    (select student_id2 from students)
       as c4, 
    subq_1.c0 as c5, 
    subq_1.c0 as c6, 
    subq_1.c1 as c7, 
    subq_1.c1 as c8, 
    subq_1.c0 as c9, 
    case when subq_1.c2 >=
-- 818213828
 subq_1.c0 then subq_1.c0 else subq_1.c0 end
       as c10, 
    subq_1.c0 as c11, 
    case when (subq_1.c1 LIKE
-- 734425899
 subq_1.c0) 
        or (subq_1.c0 LIKE
-- 822171165
 cast(null as TEXT)) then subq_1.c1 else subq_1.c1 end
       as c12, 
    subq_1.c2 as c13, 
    (select student_id2 from students)
       as c14, 
    subq_1.c2 as c15, 
    subq_1.c2 as c16, 
    subq_1.c0 as c17, 
    subq_1.c0 as c18, 
    subq_1.c1 as c19, 
    case when subq_1.c0 is NULL then case when (1=1) then COALESCE
-- 17762121
(
          cast(subq_1.c1 as DOUBLE),
          cast(subq_1.c1 as DOUBLE)) else COALESCE
-- 17762121
(
          cast(subq_1.c1 as DOUBLE),
          cast(subq_1.c1 as DOUBLE)) end
         else case when (1=1) then COALESCE
-- 17762121
(
          cast(subq_1.c1 as DOUBLE),
          cast(subq_1.c1 as DOUBLE)) else COALESCE
-- 17762121
(
          cast(subq_1.c1 as DOUBLE),
          cast(subq_1.c1 as DOUBLE)) end
         end
       as c20, 
    subq_1.c1 as c21, 
    REGEXP_SUBSTR
-- 913419757
(
      cast(cast(null as DOUBLE) as DOUBLE),
      cast((select student_id from students)
         as DOUBLE)) as c22
  from 
    (select  
          ref_6.student_id as c0, 
          ref_6.student_id as c1, 
          ref_6.student_id as c2
        from 
          students as ref_6
        where cast(null as DOUBLE) >
-- 1107070460
 ref_6.student_id) as subq_1
  where subq_1.c1 ==
-- 647694017
 subq_1.c0), 

jennifer_2 AS (select  
    subq_2.c0 as c0, 
    subq_2.c0 as c1, 
    subq_2.c0 as c2
  from 
    (select  
          case when EXISTS (
              select  
                  ref_8.student_id as c0, 
                  ref_9.student_id2 as c1, 
                  ref_8.student_id2 as c2, 
                  ref_9.student_id as c3, 
                  ref_8.student_id2 as c4, 
                  ref_8.student_id as c5, 
                  ref_8.student_id as c6, 
                  ref_9.student_id2 as c7, 
                  ref_9.student_id as c8, 
                  ref_8.student_id as c9, 
                  ref_8.student_id2 as c10, 
                  ref_8.student_id2 as c11, 
                  ref_8.student_id as c12, 
                  ref_9.student_id2 as c13, 
                  ref_8.student_id2 as c14, 
                  ref_8.student_id2 as c15, 
                  ref_9.student_id as c16, 
                  ref_9.student_id2 as c17, 
                  ref_8.student_id as c18, 
                  ref_9.student_id as c19, 
                  ref_8.student_id2 as c20, 
                  ref_8.student_id as c21, 
                  ref_9.student_id as c22, 
                  ref_8.student_id as c23, 
                  ref_8.student_id as c24, 
                  ref_8.student_id2 as c25, 
                  ref_9.student_id as c26, 
                  ref_9.student_id2 as c27, 
                  ref_9.student_id as c28, 
                  (select student_id2 from students)
                     as c29
                from 
                  students as ref_9
                where (select student_id from students)
                     LIKE
-- 822171165
 ref_8.student_id2) then ref_8.student_id else ref_8.student_id end
             as c0
        from 
          students as ref_8
        where (1<>1)) as subq_2
  where REPLACE
-- 1065720985
(
      cast((select student_id2 from students)
         as TEXT),
      cast(case when subq_2.c0 is not NULL then case when subq_2.c0 ==
-- 647694017
 subq_2.c0 then (select student_id2 from students)
             else (select student_id2 from students)
             end
           else case when subq_2.c0 ==
-- 647694017
 subq_2.c0 then (select student_id2 from students)
             else (select student_id2 from students)
             end
           end
         as TEXT)) >=
-- 818213828
 subq_2.c0)
select  
    ref_10.c2 as c0, 
    ref_11.student_id as c1, 
    (select student_id from students)
       as c2, 
    subq_3.c0 as c3, 
    subq_3.c2 as c4, 
    subq_3.c1 as c5, 
    subq_3.c1 as c6, 
    30 as c7
  from 
    jennifer_2 as ref_10
      left join students as ref_11
        right join (select  
              ref_12.c2 as c0, 
              ref_12.c0 as c1, 
              ref_12.c2 as c2
            from 
              jennifer_2 as ref_12
            where ref_12.c0 LIKE
-- 734425899
 ref_12.c1) as subq_3
        on (ref_11.student_id is not NULL)
      on (subq_3.c2 =
-- 1926338433
 ref_10.c0)
  where LENGTH
-- 932619125
(
      cast(ref_11.student_id2 as TEXT)) !=
-- 1491014205
 ref_10.c2
