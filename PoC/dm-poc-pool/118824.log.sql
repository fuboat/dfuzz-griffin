WITH 
jennifer_0 AS (select  
    subq_0.c2 as c0, 
    subq_0.c0 as c1, 
    subq_0.c8 as c2, 
    case when subq_0.c2 is not NULL then subq_0.c0 else subq_0.c0 end
       as c3, 
    (select student_id2 from students)
       as c4, 
    subq_0.c9 as c5, 
    DEGREES
-- 1648976693
(
      cast((select student_id from students)
         as DOUBLE)) as c6, 
    subq_0.c3 as c7, 
    subq_0.c6 as c8, 
    subq_0.c7 as c9, 
    subq_0.c9 as c10
  from 
    (select  
          ref_0.student_id2 as c0, 
          ref_0.student_id as c1, 
          95 as c2, 
          ref_0.student_id2 as c3, 
          ref_0.student_id2 as c4, 
          ref_0.student_id as c5, 
          ref_0.student_id2 as c6, 
          case when (ref_0.student_id2 is NULL) 
              and (EXISTS (
                select  
                    73 as c0
                  from 
                    students as ref_1
                  where (ref_0.student_id LIKE
-- 437171682
 ref_0.student_id2) 
                    and ((ref_0.student_id2 is not NULL) 
                      or (ref_1.student_id LIKE
-- 438459072
 ref_0.student_id)))) then ref_0.student_id else ref_0.student_id end
             as c7, 
          ref_0.student_id2 as c8, 
          ref_0.student_id2 as c9
        from 
          students as ref_0
        where (EXISTS (
            select  
                ref_2.student_id as c0, 
                ref_2.student_id as c1, 
                ref_2.student_id as c2
              from 
                students as ref_2
              where EXISTS (
                select  
                    ref_0.student_id as c0, 
                    ref_0.student_id2 as c1, 
                    ref_3.student_id as c2, 
                    ref_2.student_id2 as c3, 
                    ref_2.student_id as c4
                  from 
                    students as ref_3
                  where ref_3.student_id LIKE
-- 438459072
 ref_2.student_id))) 
          and (ref_0.student_id2 LIKE
-- 840326807
 ref_0.student_id)) as subq_0
  where subq_0.c7 LIKE
-- 438459072
 cast(coalesce(subq_0.c1,
      subq_0.c7) as DOUBLE)), 

jennifer_1 AS (select  
    (select student_id2 from students)
       as c0, 
    ref_5.student_id2 as c1
  from 
    (select  
            ref_4.student_id as c0, 
            ref_4.student_id2 as c1, 
            ref_4.student_id as c2, 
            ref_4.student_id2 as c3, 
            ref_4.student_id2 as c4, 
            ref_4.student_id2 as c5, 
            ref_4.student_id as c6, 
            ref_4.student_id2 as c7, 
            ref_4.student_id2 as c8, 
            ref_4.student_id as c9, 
            ref_4.student_id2 as c10, 
            (select student_id2 from students)
               as c11, 
            ref_4.student_id as c12, 
            ref_4.student_id2 as c13, 
            ref_4.student_id as c14
          from 
            students as ref_4
          where ((1<>1)) 
            and ((1<>1))) as subq_1
      inner join students as ref_5
      on (subq_1.c6 >
-- 2055082152
 subq_1.c6)
  where (EXISTS (
      select  
          cast(coalesce(ref_7.student_id,
            subq_1.c0) as DOUBLE) as c0
        from 
          students as ref_6
                right join students as ref_7
                on ((1<>1))
              right join students as ref_8
              on ((1=1))
            left join students as ref_9
            on ((subq_1.c2 <
-- 585920740
 ref_8.student_id) 
                and (((1=1)) 
                  and (ref_5.student_id ==
-- 320738553
 ref_8.student_id)))
        where ref_9.student_id ==
-- 320738553
 ref_8.student_id)) 
    and ((1<>1))), 

jennifer_2 AS (select  
    subq_2.c0 as c0, 
    subq_2.c0 as c1, 
    79 as c2, 
    case when subq_2.c0 >
-- 2055082152
 subq_2.c0 then subq_2.c0 else subq_2.c0 end
       as c3, 
    (select student_id2 from students)
       as c4
  from 
    (select  
          ref_10.student_id as c0
        from 
          students as ref_10
        where (ref_10.student_id2 LIKE
-- 840326807
 ref_10.student_id) 
          or ((ref_10.student_id2 is not NULL) 
            or (ref_10.student_id2 LIKE
-- 1066167740
 ref_10.student_id2))) as subq_2
  where subq_2.c0 is NULL)
select  
    (select student_id2 from students)
       as c0, 
    subq_3.c0 as c1, 
    CHAR
-- 96739313
(
      cast(subq_4.c7 as DOUBLE)) as c2, 
    subq_4.c6 as c3, 
    subq_4.c1 as c4, 
    case when EXISTS (
        select  
            subq_4.c3 as c0, 
            subq_3.c0 as c1, 
            ref_17.c0 as c2, 
            ref_17.c1 as c3, 
            subq_3.c0 as c4, 
            subq_3.c0 as c5, 
            subq_3.c0 as c6, 
            subq_3.c0 as c7, 
            subq_4.c8 as c8, 
            ref_17.c1 as c9, 
            subq_3.c0 as c10, 
            subq_3.c0 as c11, 
            subq_3.c0 as c12, 
            subq_3.c0 as c13, 
            subq_3.c0 as c14
          from 
            jennifer_1 as ref_17
          where (1<>1)) then cast(coalesce(25,
        subq_3.c0) as INT) else cast(coalesce(25,
        subq_3.c0) as INT) end
       as c5, 
    cast(nullif(subq_3.c0,
      case when EXISTS (
          select  
              subq_3.c0 as c0, 
              ref_18.c9 as c1, 
              (select student_id2 from students)
                 as c2, 
              subq_3.c0 as c3, 
              subq_3.c0 as c4, 
              subq_3.c0 as c5, 
              subq_3.c0 as c6, 
              ref_19.student_id2 as c7, 
              subq_3.c0 as c8, 
              subq_4.c3 as c9, 
              subq_3.c0 as c10, 
              subq_3.c0 as c11, 
              ref_19.student_id2 as c12
            from 
              jennifer_0 as ref_18
                left join students as ref_19
                on (ref_19.student_id MOD
-- 311764550
 ref_18.c9)
            where subq_4.c6 is NULL) then subq_4.c2 else subq_4.c2 end
        ) as INT) as c6, 
    subq_3.c0 as c7
  from 
    (select  
            ref_13.c2 as c0
          from 
            jennifer_1 as ref_11
              inner join students as ref_12
                inner join jennifer_2 as ref_13
                on (ref_13.c0 is NULL)
              on (ref_13.c1 LIKE
-- 438459072
 ref_12.student_id)
          where ref_11.c1 LIKE
-- 1066167740
 ref_13.c4) as subq_3
      inner join (select  
            ref_14.student_id2 as c0, 
            ref_14.student_id2 as c1, 
            97 as c2, 
            ref_14.student_id2 as c3, 
            ref_15.c0 as c4, 
            ref_14.student_id2 as c5, 
            ref_15.c0 as c6, 
            ref_14.student_id as c7, 
            ref_15.c0 as c8, 
            ref_15.c1 as c9
          from 
            students as ref_14
              left join jennifer_1 as ref_15
              on (ref_14.student_id !=
-- 918126031
 ref_14.student_id)
          where EXISTS (
            select  
                ref_15.c0 as c0, 
                ref_16.student_id as c1
              from 
                students as ref_16
              where (select student_id from students)
                   MOD
-- 311764550
 ref_16.student_id)) as subq_4
      on (CONCAT
-- 1835822384
(
            cast(subq_4.c7 as DOUBLE),
            cast(subq_4.c0 as TEXT)) <=
-- 1621602376
 subq_4.c7)
  where (subq_4.c7 =
-- 475053424
 cast(null as DOUBLE)) 
    or (subq_4.c8 is NULL)
