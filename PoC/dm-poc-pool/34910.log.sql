WITH 
jennifer_0 AS (select  
    subq_0.c2 as c0, 
    subq_0.c0 as c1, 
    subq_0.c0 as c2, 
    subq_0.c1 as c3, 
    subq_0.c0 as c4, 
    4 as c5, 
    subq_0.c0 as c6, 
    LOCATE
-- 625032172
(
      cast(subq_0.c2 as DOUBLE),
      cast(subq_0.c0 as DOUBLE)) as c7, 
    subq_0.c0 as c8, 
    ROUND
-- 524688209
(
      cast(subq_0.c1 as DOUBLE),
      cast(subq_0.c2 as DOUBLE)) as c9, 
    subq_0.c0 as c10, 
    subq_0.c1 as c11, 
    cast(nullif(case when (select student_id from students)
             >=
-- 706043324
 subq_0.c0 then subq_0.c0 else subq_0.c0 end
        ,
      subq_0.c1) as DOUBLE) as c12, 
    (select student_id from students)
       as c13, 
    subq_0.c0 as c14, 
    subq_0.c1 as c15, 
    subq_0.c0 as c16, 
    case when subq_0.c2 ==
-- 1504569917
 subq_0.c0 then subq_0.c2 else subq_0.c2 end
       as c17, 
    subq_0.c0 as c18, 
    subq_0.c2 as c19, 
    cast(coalesce(subq_0.c2,
      subq_0.c0) as DOUBLE) as c20, 
    (select student_id from students)
       as c21, 
    subq_0.c0 as c22, 
    subq_0.c1 as c23, 
    subq_0.c2 as c24, 
    subq_0.c2 as c25, 
    subq_0.c2 as c26
  from 
    (select  
          case when (EXISTS (
                select  
                    ref_1.student_id as c0
                  from 
                    students as ref_1
                  where (EXISTS (
                      select  
                          ref_0.student_id as c0
                        from 
                          students as ref_2
                        where ref_2.student_id ==
-- 1504569917
 ref_0.student_id)) 
                    and (cast(null as DOUBLE) LIKE
-- 496987743
 ref_1.student_id))) 
              and ((ref_0.student_id <=
-- 532670688
 ref_0.student_id) 
                and (ref_0.student_id LIKE
-- 496987743
 ref_0.student_id)) then ref_0.student_id else ref_0.student_id end
             as c0, 
          ref_0.student_id as c1, 
          ref_0.student_id as c2
        from 
          students as ref_0
        where (ref_0.student_id MOD
-- 159259470
 (select student_id from students)
              ) 
          or (ref_0.student_id MOD
-- 159259470
 ref_0.student_id)) as subq_0
  where (EXISTS (
      select  
          32 as c0
        from 
          students as ref_3
        where ref_3.student_id is not NULL)) 
    or (case when subq_0.c2 =
-- 492067917
 subq_0.c1 then case when (1<>1) then subq_0.c0 else subq_0.c0 end
           else case when (1<>1) then subq_0.c0 else subq_0.c0 end
           end
         is not NULL)), 

jennifer_1 AS (select  
    case when (select student_id from students)
           !=
-- 352118606
 subq_1.c0 then subq_1.c0 else subq_1.c0 end
       as c0
  from 
    (select  
          ref_4.student_id as c0
        from 
          students as ref_4
        where ref_4.student_id >
-- 680466996
 ref_4.student_id) as subq_1
  where subq_1.c0 LIKE
-- 496987743
 subq_1.c0), 

jennifer_2 AS (select  
    subq_2.c0 as c0, 
    subq_2.c0 as c1, 
    subq_2.c0 as c2, 
    subq_2.c0 as c3, 
    subq_2.c0 as c4
  from 
    (select  
          ref_6.student_id as c0
        from 
          students as ref_5
            inner join students as ref_6
              inner join students as ref_7
              on (ref_6.student_id =
-- 492067917
 (select student_id from students)
                    )
            on (ref_6.student_id <=
-- 532670688
 ref_7.student_id)
        where ref_6.student_id >=
-- 706043324
 (select student_id from students)
            ) as subq_2
  where subq_2.c0 >=
-- 706043324
 cast(null as DOUBLE)), 

jennifer_3 AS (select  
    ref_13.student_id as c0
  from 
    (select  
            ref_8.student_id as c0, 
            ref_9.student_id as c1, 
            ref_9.student_id as c2, 
            ref_9.student_id as c3, 
            ref_9.student_id as c4, 
            ref_9.student_id as c5, 
            ref_8.student_id as c6, 
            ref_8.student_id as c7, 
            64 as c8
          from 
            students as ref_8
                left join students as ref_9
                on ((9 is not NULL) 
                    or (ref_9.student_id LIKE
-- 496987743
 ref_9.student_id))
              inner join students as ref_10
              on ((ref_9.student_id ==
-- 1504569917
 ref_10.student_id) 
                  and (cast(null as DOUBLE) <
-- 1395235128
 ref_10.student_id))
          where ref_8.student_id LIKE
-- 496987743
 ref_8.student_id) as subq_3
      left join students as ref_11
          left join students as ref_12
              left join students as ref_13
              on (ref_12.student_id = ref_13.student_id )
            inner join students as ref_14
              left join students as ref_15
              on ((1<>1))
            on (ref_13.student_id LIKE
-- 496987743
 ref_14.student_id)
          on (ref_12.student_id MOD
-- 159259470
 cast(null as DOUBLE))
        right join students as ref_16
            right join students as ref_17
            on (cast(null as DOUBLE) =
-- 492067917
 ref_16.student_id)
          inner join students as ref_18
          on (EXISTS (
              select  
                  (select student_id from students)
                     as c0, 
                  ref_17.student_id as c1, 
                  ref_18.student_id as c2
                from 
                  students as ref_19
                where ((ref_16.student_id >
-- 680466996
 ref_19.student_id) 
                    and (ref_19.student_id !=
-- 352118606
 ref_16.student_id)) 
                  or (ref_16.student_id MOD
-- 159259470
 ref_17.student_id)))
        on (ref_13.student_id = ref_18.student_id )
      on (EXISTS (
          select  
              ref_18.student_id as c0, 
              ref_17.student_id as c1, 
              ref_13.student_id as c2, 
              27 as c3, 
              ref_11.student_id as c4, 
              ref_17.student_id as c5, 
              ref_11.student_id as c6, 
              ref_17.student_id as c7
            from 
              students as ref_20
            where ref_20.student_id LIKE
-- 496987743
 ref_18.student_id))
  where (select student_id from students)
       <=
-- 532670688
 subq_3.c6)
select  
    ref_21.c0 as c0, 
    27 as c1, 
    65 as c2, 
    ref_21.c0 as c3
  from 
    jennifer_3 as ref_21
  where CONCAT
-- 745425661
(
      cast(ref_21.c0 as DOUBLE),
      cast(case when EXISTS (
          select  
              ref_22.c14 as c0
            from 
              jennifer_0 as ref_22
            where (ref_21.c0 !=
-- 352118606
 ref_22.c25) 
              or (ref_22.c25 !=
-- 352118606
 ref_22.c24)) then ref_21.c0 else ref_21.c0 end
         as DOUBLE)) >=
-- 706043324
 ref_21.c0
