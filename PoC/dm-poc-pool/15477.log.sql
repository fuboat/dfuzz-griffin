WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1
  from 
    (select  
          case when EXISTS (
              select  
                  ref_1.student_id as c0, 
                  ref_0.student_id as c1, 
                  ref_0.student_id as c2, 
                  ref_1.student_id2 as c3, 
                  60 as c4, 
                  ref_1.student_id as c5, 
                  ref_1.student_id as c6, 
                  ref_0.student_id2 as c7, 
                  ref_1.student_id2 as c8, 
                  ref_0.student_id2 as c9, 
                  ref_0.student_id2 as c10, 
                  ref_0.student_id as c11
                from 
                  students as ref_1
                where ref_1.student_id2 LIKE
-- 1891766632
 ref_0.student_id2) then ref_0.student_id else ref_0.student_id end
             as c0
        from 
          students as ref_0
        where ((1<>1)) 
          or ((1<>1))) as subq_0
  where case when subq_0.c0 ==
-- 693856841
 subq_0.c0 then case when subq_0.c0 LIKE
-- 792389733
 subq_0.c0 then cast(null as TEXT) else cast(null as TEXT) end
         else case when subq_0.c0 LIKE
-- 792389733
 subq_0.c0 then cast(null as TEXT) else cast(null as TEXT) end
         end
       LIKE
-- 880289773
 subq_0.c0), 

jennifer_1 AS (select  
    ref_3.student_id as c0, 
    ISNUMERIC
-- 1314042365
(
      cast(ref_3.student_id2 as TEXT)) as c1, 
    ref_2.student_id as c2, 
    ref_2.student_id2 as c3, 
    ref_2.student_id as c4
  from 
    students as ref_2
      left join students as ref_3
      on (ref_2.student_id >=
-- 242138651
 cast(null as DOUBLE))
  where ref_2.student_id2 is not NULL), 

jennifer_2 AS (select  
    subq_1.c4 as c0, 
    (select student_id2 from students)
       as c1, 
    cast(nullif((select student_id from students)
        ,
      (select student_id from students)
        ) as DOUBLE) as c2, 
    subq_1.c3 as c3, 
    case when (1<>1) then subq_1.c2 else subq_1.c2 end
       as c4
  from 
    (select  
          ref_4.student_id as c0, 
          ref_4.student_id as c1, 
          ref_4.student_id2 as c2, 
          ref_4.student_id2 as c3, 
          ref_4.student_id2 as c4
        from 
          students as ref_4
        where (ref_4.student_id MOD
-- 1566127179
 ref_4.student_id) 
          and ((ref_4.student_id2 is NULL) 
            and ((ref_4.student_id is not NULL) 
              and (ref_4.student_id !=
-- 2019271173
 ref_4.student_id)))) as subq_1
  where subq_1.c1 is not NULL), 

jennifer_3 AS (select  
    subq_2.c0 as c0, 
    subq_2.c0 as c1
  from 
    students as ref_5
      inner join (select  
            (select student_id from students)
               as c0
          from 
            students as ref_6
              left join students as ref_7
              on (ref_7.student_id >
-- 851778017
 ref_7.student_id)
          where ref_7.student_id LIKE
-- 1523958425
 ref_7.student_id2) as subq_2
      on (ref_5.student_id =
-- 24798203
 ref_5.student_id)
  where subq_2.c0 MOD
-- 1566127179
 subq_2.c0), 

jennifer_4 AS (select  
    subq_3.c13 as c0, 
    subq_4.c3 as c1
  from 
    (select  
            31 as c0, 
            ref_10.student_id as c1, 
            ref_9.student_id2 as c2, 
            ref_8.student_id as c3, 
            ref_10.student_id2 as c4, 
            ref_9.student_id2 as c5, 
            ref_8.student_id as c6, 
            100 as c7, 
            ref_10.student_id2 as c8, 
            (select student_id2 from students)
               as c9, 
            ref_10.student_id as c10, 
            ref_10.student_id2 as c11, 
            ref_9.student_id as c12, 
            ref_10.student_id as c13, 
            ref_10.student_id as c14, 
            ref_9.student_id as c15
          from 
            students as ref_8
                left join students as ref_9
                on (ref_8.student_id <
-- 878262431
 ref_9.student_id)
              left join students as ref_10
              on (ref_9.student_id = ref_10.student_id )
          where (cast(null as TEXT) LIKE
-- 1891766632
 (select student_id2 from students)
                ) 
            or ((ref_9.student_id !=
-- 2019271173
 ref_8.student_id) 
              and (ref_8.student_id2 LIKE
-- 880289773
 cast(null as DOUBLE)))) as subq_3
      left join (select  
            ref_11.student_id as c0, 
            ref_11.student_id2 as c1, 
            ref_11.student_id2 as c2, 
            (select student_id2 from students)
               as c3, 
            ref_11.student_id as c4
          from 
            students as ref_11
              inner join students as ref_12
              on (ref_12.student_id LIKE
-- 792389733
 ref_11.student_id)
          where (select student_id from students)
               <
-- 878262431
 ref_11.student_id) as subq_4
      on (subq_3.c3 LIKE
-- 792389733
 subq_4.c0)
  where subq_3.c6 LIKE
-- 1523958425
 subq_3.c11), 

jennifer_5 AS (select  
    case when (subq_5.c0 <>
-- 1068250649
 subq_5.c0) 
        and (subq_5.c0 MOD
-- 1566127179
 subq_5.c0) then subq_5.c2 else subq_5.c2 end
       as c0, 
    subq_5.c4 as c1, 
    subq_5.c0 as c2, 
    REVERSE
-- 1882175406
(
      cast(subq_5.c0 as DOUBLE)) as c3
  from 
    (select  
          ref_13.student_id as c0, 
          ref_16.student_id2 as c1, 
          LOCATE
-- 1534959656
(
            cast(ref_13.student_id as DOUBLE),
            cast(ref_13.student_id2 as TEXT)) as c2, 
          53 as c3, 
          (select student_id2 from students)
             as c4, 
          ref_13.student_id2 as c5
        from 
          students as ref_13
                inner join students as ref_14
                on (ref_13.student_id2 LIKE
-- 1891766632
 ref_14.student_id2)
              inner join students as ref_15
              on ((ref_13.student_id LIKE
-- 792389733
 ref_14.student_id) 
                  or (ref_15.student_id <
-- 878262431
 ref_15.student_id))
            inner join students as ref_16
            on (ref_14.student_id is NULL)
        where (ref_16.student_id >
-- 851778017
 ref_15.student_id) 
          and (ref_14.student_id2 LIKE
-- 1891766632
 ref_15.student_id2)) as subq_5
  where subq_5.c0 >
-- 851778017
 cast(coalesce(cast(null as DOUBLE),
      subq_5.c0) as DOUBLE))
select  
    20 as c0, 
    subq_6.c6 as c1, 
    subq_6.c7 as c2, 
    ref_18.c1 as c3, 
    ref_18.c1 as c4, 
    ref_18.c0 as c5, 
    subq_6.c3 as c6, 
    subq_6.c0 as c7, 
    (select student_id2 from students)
       as c8, 
    ref_18.c0 as c9, 
    ref_18.c1 as c10, 
    subq_6.c7 as c11, 
    subq_6.c5 as c12, 
    cast(nullif(subq_6.c8,
      subq_6.c8) as DOUBLE) as c13
  from 
    (select  
            ref_17.c0 as c0, 
            ref_17.c1 as c1, 
            ref_17.c0 as c2, 
            ref_17.c1 as c3, 
            ref_17.c0 as c4, 
            ref_17.c1 as c5, 
            ref_17.c1 as c6, 
            ref_17.c1 as c7, 
            ref_17.c0 as c8, 
            ref_17.c0 as c9
          from 
            jennifer_3 as ref_17
          where ref_17.c1 !=
-- 2019271173
 ref_17.c0) as subq_6
      left join jennifer_0 as ref_18
      on (((subq_6.c3 is NULL) 
            and (subq_6.c8 <>
-- 1068250649
 ref_18.c0)) 
          and (((1<>1)) 
            and (subq_6.c5 !=
-- 2019271173
 ref_18.c0)))
  where ref_18.c1 is not NULL
