WITH 
jennifer_0 AS (select  
    cast(coalesce(ref_0.student_id,
      ref_0.student_id) as DOUBLE) as c0, 
    ref_0.student_id as c1, 
    FIELD
-- 1937477084
(
      cast(ref_0.student_id as DOUBLE),
      cast(ref_0.student_id as DOUBLE)) as c2, 
    (select student_id from students)
       as c3, 
    ref_0.student_id as c4, 
    ref_0.student_id as c5
  from 
    students as ref_0
  where (ref_0.student_id <=
-- 424238335
 ref_0.student_id) 
    or ((1<>1))), 

jennifer_1 AS (select  
    subq_0.c9 as c0, 
    subq_0.c0 as c1, 
    case when subq_0.c5 <=
-- 424238335
 subq_0.c9 then subq_0.c3 else subq_0.c3 end
       as c2, 
    subq_0.c2 as c3, 
    subq_0.c5 as c4, 
    94 as c5, 
    subq_0.c14 as c6
  from 
    (select  
          ref_1.student_id as c0, 
          ref_1.student_id as c1, 
          ref_1.student_id as c2, 
          ref_1.student_id as c3, 
          ref_1.student_id as c4, 
          ref_1.student_id as c5, 
          ref_1.student_id as c6, 
          ref_1.student_id as c7, 
          20 as c8, 
          ref_1.student_id as c9, 
          ref_1.student_id as c10, 
          ref_1.student_id as c11, 
          ref_1.student_id as c12, 
          cast(coalesce(ref_1.student_id,
            ref_1.student_id) as DOUBLE) as c13, 
          ref_1.student_id as c14
        from 
          students as ref_1
        where ref_1.student_id >
-- 1189641421
 ref_1.student_id) as subq_0
  where subq_0.c0 !=
-- 1804289383
 cast(null as DOUBLE)), 

jennifer_2 AS (select  
    subq_1.c0 as c0
  from 
    (select  
          case when (((ref_2.student_id !=
-- 1804289383
 ref_2.student_id) 
                  and (ref_2.student_id ==
-- 596516649
 ref_2.student_id)) 
                and ((select student_id from students)
                     =
-- 1649760492
 ref_2.student_id)) 
              and (EXISTS (
                select  
                    ref_2.student_id as c0, 
                    (select student_id from students)
                       as c1, 
                    ref_3.student_id as c2
                  from 
                    students as ref_3
                  where EXISTS (
                    select  
                        ref_3.student_id as c0, 
                        ref_3.student_id as c1, 
                        ref_4.student_id as c2, 
                        ref_2.student_id as c3, 
                        ref_3.student_id as c4, 
                        ref_3.student_id as c5, 
                        ref_4.student_id as c6, 
                        ref_3.student_id as c7, 
                        (select student_id from students)
                           as c8, 
                        ref_2.student_id as c9, 
                        ref_2.student_id as c10, 
                        ref_4.student_id as c11, 
                        ref_3.student_id as c12, 
                        ref_2.student_id as c13
                      from 
                        students as ref_4
                      where ref_4.student_id LIKE
-- 1350490027
 ref_2.student_id))) then ref_2.student_id else ref_2.student_id end
             as c0, 
          ref_2.student_id as c1
        from 
          students as ref_2
        where ref_2.student_id >=
-- 1025202362
 ref_2.student_id) as subq_1
  where (subq_1.c0 >=
-- 1025202362
 LEAST
-- 855636226
(
        cast(subq_1.c1 as DOUBLE),
        cast(LTRIM
-- 1063958031
(
          cast(subq_1.c0 as DOUBLE),
          cast(subq_1.c0 as DOUBLE)) as DOUBLE))) 
    and ((subq_1.c0 ==
-- 596516649
 subq_1.c0) 
      or (subq_1.c1 =
-- 1649760492
 subq_1.c1))), 

jennifer_3 AS (select  
    ref_5.student_id as c0
  from 
    students as ref_5
  where ref_5.student_id MOD
-- 783368690
 ref_5.student_id), 

jennifer_4 AS (select  
    ref_10.student_id as c0, 
    ref_12.student_id as c1
  from 
    students as ref_6
        left join students as ref_7
              inner join students as ref_8
              on (ref_7.student_id <=
-- 424238335
 (select student_id from students)
                    )
            left join students as ref_9
            on (ref_8.student_id <=
-- 424238335
 ref_8.student_id)
          inner join students as ref_10
              left join students as ref_11
                right join students as ref_12
                on (ref_11.student_id =
-- 1649760492
 ref_12.student_id)
              on ((1<>1))
            left join students as ref_13
            on ((ref_10.student_id =
-- 1649760492
 ref_13.student_id) 
                or (ref_13.student_id !=
-- 1804289383
 ref_12.student_id))
          on (ref_7.student_id = ref_13.student_id )
        on (ref_10.student_id >=
-- 1025202362
 ref_11.student_id)
      inner join (select  
            ref_15.student_id as c0, 
            ref_15.student_id as c1, 
            ref_14.student_id as c2, 
            ref_15.student_id as c3, 
            ref_15.student_id as c4, 
            ref_14.student_id as c5, 
            ref_14.student_id as c6, 
            ref_15.student_id as c7, 
            ref_14.student_id as c8, 
            ref_15.student_id as c9, 
            ref_15.student_id as c10, 
            ref_14.student_id as c11, 
            ref_15.student_id as c12
          from 
            students as ref_14
              left join students as ref_15
              on (ref_14.student_id = ref_15.student_id )
          where ref_15.student_id =
-- 1649760492
 cast(null as DOUBLE)) as subq_2
      on (ref_6.student_id is not NULL)
  where subq_2.c1 LIKE
-- 1350490027
 case when cast(null as DOUBLE) >=
-- 1025202362
 subq_2.c3 then ref_6.student_id else ref_6.student_id end
      )
select  
    ref_29.c0 as c0, 
    ref_19.c5 as c1, 
    case when ref_18.c0 >=
-- 1025202362
 ref_25.c0 then ref_29.c0 else ref_29.c0 end
       as c2, 
    ref_26.c0 as c3, 
    ref_18.c1 as c4, 
    ref_16.c0 as c5, 
    ref_26.c1 as c6, 
    cast(nullif(ref_17.student_id,
      ref_25.c0) as DOUBLE) as c7, 
    ref_22.student_id as c8, 
    ISNUMERIC
-- 2053999932
(
      cast(ref_17.student_id as DOUBLE)) as c9, 
    ref_16.c0 as c10
  from 
    jennifer_2 as ref_16
          inner join students as ref_17
          on (ref_16.c0 !=
-- 1804289383
 ref_17.student_id)
        inner join jennifer_0 as ref_18
            inner join jennifer_0 as ref_19
            on ((ref_18.c4 >=
-- 1025202362
 ref_19.c5) 
                and (((select student_id from students)
                       MOD
-- 783368690
 ref_18.c1) 
                  or (ref_18.c1 <>
-- 719885386
 ref_19.c0)))
          right join jennifer_0 as ref_20
              inner join students as ref_21
                left join students as ref_22
                on ((select student_id from students)
                       <=
-- 424238335
 ref_22.student_id)
              on (ref_20.c3 = ref_22.student_id )
            right join students as ref_23
            on (ref_20.c5 ==
-- 596516649
 ref_20.c5)
          on (EXISTS (
              select  
                  ref_18.c2 as c0
                from 
                  students as ref_24
                where ref_20.c1 is NULL))
        on (((ref_20.c0 ==
-- 596516649
 ref_19.c1) 
              or (ref_17.student_id is NULL)) 
            and (ref_23.student_id is not NULL))
      inner join jennifer_0 as ref_25
          right join jennifer_4 as ref_26
            inner join students as ref_27
            on (ref_26.c0 !=
-- 1804289383
 cast(null as DOUBLE))
          on (ref_27.student_id >=
-- 1025202362
 ref_25.c1)
        inner join jennifer_4 as ref_28
          inner join jennifer_2 as ref_29
          on ((1<>1))
        on (ref_26.c1 = ref_28.c0 )
      on (ref_19.c3 = ref_29.c0 )
  where ((ref_28.c1 >=
-- 1025202362
 ref_18.c4) 
      and ((EXISTS (
          select  
              ref_29.c0 as c0, 
              ref_25.c5 as c1, 
              ref_19.c4 as c2, 
              ref_19.c3 as c3, 
              ref_25.c5 as c4, 
              ref_17.student_id as c5, 
              ref_28.c1 as c6
            from 
              jennifer_2 as ref_30
            where (1<>1))) 
        and (ref_18.c4 !=
-- 1804289383
 cast(null as DOUBLE)))) 
    and ((ref_18.c4 MOD
-- 783368690
 case when ref_25.c1 is NULL then ref_16.c0 else ref_16.c0 end
          ) 
      or ((select student_id from students)
           MOD
-- 783368690
 ref_28.c1))
