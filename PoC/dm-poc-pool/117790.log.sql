WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    ref_1.student_id as c1, 
    subq_0.c0 as c2
  from 
    (select  
            ref_0.student_id2 as c0, 
            ref_0.student_id as c1
          from 
            students as ref_0
          where ref_0.student_id <>
-- 1068250649
 (select student_id from students)
              ) as subq_0
      inner join students as ref_1
      on ((1=1))
  where subq_0.c1 MOD
-- 1566127179
 ref_1.student_id), 

jennifer_1 AS (select  
    ref_5.student_id2 as c0
  from 
    (select  
            ref_2.student_id2 as c0, 
            (select student_id from students)
               as c1, 
            ref_2.student_id as c2, 
            ref_2.student_id as c3, 
            ref_2.student_id2 as c4, 
            ref_3.student_id as c5, 
            ref_3.student_id as c6
          from 
            students as ref_2
              right join students as ref_3
              on (ref_2.student_id is not NULL)
          where ref_2.student_id <>
-- 1068250649
 ref_3.student_id) as subq_1
      right join students as ref_4
        inner join students as ref_5
        on (ref_4.student_id >
-- 851778017
 ref_5.student_id)
      on (subq_1.c6 <
-- 878262431
 ref_4.student_id)
  where (((subq_1.c4 is NULL) 
        and (subq_1.c3 >
-- 851778017
 ref_4.student_id)) 
      or ((1=1))) 
    or (ref_5.student_id <=
-- 1065066623
 subq_1.c2)), 

jennifer_2 AS (select  
    subq_2.c9 as c0, 
    subq_2.c0 as c1, 
    subq_2.c1 as c2, 
    subq_2.c3 as c3, 
    subq_2.c4 as c4, 
    subq_2.c2 as c5, 
    subq_2.c9 as c6, 
    REGEXP_SUBSTR
-- 680835785
(
      cast(subq_2.c2 as TEXT),
      cast(subq_2.c4 as DOUBLE)) as c7
  from 
    (select  
          case when EXISTS (
              select  
                  ref_6.student_id2 as c0, 
                  ref_10.student_id as c1, 
                  ref_8.student_id2 as c2
                from 
                  students as ref_10
                where (cast(null as DOUBLE) >
-- 851778017
 ref_8.student_id) 
                  or (ref_9.student_id2 LIKE
-- 1891766632
 ref_10.student_id2)) then ref_9.student_id else ref_9.student_id end
             as c0, 
          ref_8.student_id2 as c1, 
          ref_6.student_id2 as c2, 
          ref_6.student_id2 as c3, 
          ref_6.student_id as c4, 
          ref_9.student_id as c5, 
          ref_8.student_id2 as c6, 
          (select student_id2 from students)
             as c7, 
          ref_6.student_id2 as c8, 
          ref_8.student_id2 as c9, 
          ref_7.student_id as c10, 
          ref_6.student_id as c11
        from 
          students as ref_6
            left join students as ref_7
                right join students as ref_8
                on ((1<>1))
              left join students as ref_9
              on ((select student_id from students)
                     <
-- 878262431
 ref_7.student_id)
            on ((1=1))
        where (((ref_6.student_id2 LIKE
-- 880289773
 ref_7.student_id) 
              or (ref_9.student_id <
-- 878262431
 ref_7.student_id)) 
            and (55 is not NULL)) 
          and (ref_9.student_id <
-- 878262431
 ref_6.student_id)) as subq_2
  where EXISTS (
    select  
        ref_11.student_id as c0, 
        subq_2.c1 as c1, 
        case when EXISTS (
            select  
                ref_12.student_id2 as c0, 
                subq_2.c9 as c1
              from 
                students as ref_12
              where cast(null as DOUBLE) =
-- 24798203
 (select student_id from students)
                  ) then subq_2.c0 else subq_2.c0 end
           as c2, 
        ref_11.student_id as c3, 
        subq_2.c1 as c4, 
        case when (ref_11.student_id LIKE
-- 792389733
 (select student_id from students)
                ) 
            or (subq_2.c0 <=
-- 1065066623
 ref_11.student_id) then ref_11.student_id2 else ref_11.student_id2 end
           as c5, 
        ref_11.student_id2 as c6, 
        ref_11.student_id as c7, 
        ref_11.student_id2 as c8, 
        ref_11.student_id2 as c9, 
        ref_11.student_id2 as c10, 
        ref_11.student_id2 as c11, 
        subq_2.c4 as c12, 
        subq_2.c11 as c13, 
        ref_11.student_id as c14, 
        cast(coalesce(subq_2.c8,
          ref_11.student_id2) as TEXT) as c15, 
        FROM_UNIXTIME
-- 1224115152
(
          cast(subq_2.c4 as DOUBLE)) as c16, 
        ref_11.student_id2 as c17, 
        (select student_id from students)
           as c18, 
        subq_2.c0 as c19, 
        84 as c20, 
        subq_2.c6 as c21
      from 
        students as ref_11
      where case when subq_2.c4 !=
-- 2019271173
 subq_2.c0 then case when subq_2.c0 <>
-- 1068250649
 subq_2.c4 then subq_2.c1 else subq_2.c1 end
             else case when subq_2.c0 <>
-- 1068250649
 subq_2.c4 then subq_2.c1 else subq_2.c1 end
             end
           is NULL))
select  
    ref_16.c0 as c0, 
    ref_16.c0 as c1
  from 
    jennifer_1 as ref_13
      left join (select  
                ref_14.c0 as c0, 
                ref_14.c0 as c1, 
                ref_14.c2 as c2, 
                ref_14.c2 as c3, 
                ref_14.c0 as c4, 
                ref_14.c0 as c5, 
                ref_14.c0 as c6, 
                ref_14.c1 as c7, 
                ref_14.c2 as c8
              from 
                jennifer_0 as ref_14
              where ref_14.c0 is not NULL) as subq_3
          left join jennifer_2 as ref_15
              left join jennifer_1 as ref_16
              on ((1<>1))
            right join students as ref_17
            on (ref_15.c7 LIKE
-- 1891766632
 ref_15.c0)
          on ((1=1))
        inner join (select  
              ref_18.student_id as c0, 
              ref_18.student_id2 as c1, 
              ref_18.student_id2 as c2, 
              ref_18.student_id as c3, 
              ref_18.student_id2 as c4, 
              ref_18.student_id2 as c5, 
              ref_18.student_id as c6, 
              ref_18.student_id as c7, 
              (select student_id2 from students)
                 as c8, 
              ref_18.student_id as c9, 
              ref_18.student_id2 as c10, 
              ref_18.student_id2 as c11, 
              (select student_id from students)
                 as c12, 
              ref_18.student_id as c13, 
              ref_18.student_id as c14
            from 
              students as ref_18
            where (ref_18.student_id LIKE
-- 792389733
 ref_18.student_id) 
              and (ref_18.student_id ==
-- 693856841
 ref_18.student_id)) as subq_4
        on ((1<>1))
      on (EXISTS (
          select  
              subq_4.c11 as c0, 
              ref_16.c0 as c1, 
              ref_16.c0 as c2, 
              ref_17.student_id as c3, 
              ref_17.student_id2 as c4, 
              (select student_id from students)
                 as c5
            from 
              jennifer_2 as ref_19
                right join jennifer_1 as ref_20
                on (subq_4.c0 >=
-- 242138651
 ref_17.student_id)
            where (1<>1)))
  where (1=1)
