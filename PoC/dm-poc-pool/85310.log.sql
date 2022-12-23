WITH 
jennifer_0 AS (select  
    case when ref_1.student_id =
-- 47830643
 subq_0.c1 then ref_0.student_id else ref_0.student_id end
       as c0, 
    ref_4.student_id2 as c1
  from 
    students as ref_0
          right join students as ref_1
          on (ref_0.student_id <
-- 891528784
 cast(null as DOUBLE))
        inner join students as ref_2
            right join students as ref_3
            on (ref_2.student_id LIKE
-- 610645107
 ref_3.student_id2)
          left join students as ref_4
          on (ref_2.student_id is not NULL)
        on (ref_1.student_id = ref_4.student_id )
      right join (select  
            ref_6.student_id2 as c0, 
            ref_5.student_id as c1, 
            ref_6.student_id as c2
          from 
            students as ref_5
              right join students as ref_6
              on (((1<>1)) 
                  or (ref_6.student_id >
-- 976668784
 ref_5.student_id))
          where ref_5.student_id ==
-- 158535326
 cast(null as DOUBLE)) as subq_0
      on (ref_2.student_id = subq_0.c1 )
  where ref_1.student_id ==
-- 158535326
 ref_2.student_id), 

jennifer_1 AS (select  
    subq_2.c7 as c0
  from 
    (select  
          subq_1.c0 as c0, 
          subq_1.c0 as c1, 
          subq_1.c2 as c2, 
          subq_1.c2 as c3, 
          subq_1.c0 as c4, 
          subq_1.c2 as c5, 
          subq_1.c0 as c6, 
          subq_1.c0 as c7, 
          subq_1.c0 as c8, 
          case when EXISTS (
              select  
                  ref_8.student_id as c0, 
                  subq_1.c1 as c1, 
                  subq_1.c1 as c2, 
                  subq_1.c2 as c3, 
                  32 as c4
                from 
                  students as ref_8
                where ref_8.student_id LIKE
-- 610645107
 ref_8.student_id2) then subq_1.c0 else subq_1.c0 end
             as c9, 
          subq_1.c2 as c10, 
          subq_1.c1 as c11, 
          (select student_id from students)
             as c12, 
          cast(coalesce(subq_1.c0,
            subq_1.c1) as DOUBLE) as c13, 
          subq_1.c2 as c14
        from 
          (select  
                ref_7.student_id as c0, 
                ref_7.student_id as c1, 
                ref_7.student_id as c2
              from 
                students as ref_7
              where ref_7.student_id ==
-- 158535326
 ref_7.student_id) as subq_1
        where ((subq_1.c0 MOD
-- 1405097218
 cast(null as DOUBLE)) 
            or ((select student_id from students)
                 is NULL)) 
          or ((1<>1))) as subq_2
  where (REPLICATE
-- 999416032
(
        cast(case when ((1=1)) 
            or (subq_2.c9 !=
-- 757950880
 subq_2.c10) then (select student_id2 from students)
             else (select student_id2 from students)
             end
           as TEXT),
        cast(subq_2.c7 as DOUBLE)) MOD
-- 1405097218
 cast(nullif((select student_id from students)
          ,
        subq_2.c7) as DOUBLE)) 
    and (EXISTS (
      select  
          subq_3.c0 as c0, 
          subq_2.c7 as c1, 
          subq_3.c0 as c2, 
          subq_2.c6 as c3, 
          subq_2.c12 as c4, 
          subq_3.c0 as c5, 
          subq_3.c0 as c6, 
          subq_2.c13 as c7, 
          subq_2.c13 as c8, 
          subq_2.c11 as c9, 
          subq_2.c1 as c10, 
          subq_2.c7 as c11, 
          subq_2.c11 as c12, 
          subq_3.c0 as c13, 
          subq_2.c1 as c14, 
          subq_3.c0 as c15, 
          subq_3.c0 as c16, 
          subq_3.c0 as c17, 
          subq_3.c0 as c18, 
          subq_2.c11 as c19, 
          subq_2.c10 as c20, 
          (select student_id from students)
             as c21, 
          subq_2.c12 as c22, 
          subq_3.c0 as c23, 
          subq_2.c0 as c24, 
          subq_3.c0 as c25, 
          subq_2.c1 as c26, 
          subq_2.c9 as c27
        from 
          (select  
                ref_9.student_id2 as c0
              from 
                students as ref_9
              where ref_9.student_id2 is NULL) as subq_3
        where subq_2.c10 <
-- 891528784
 subq_2.c14))), 

jennifer_2 AS (select  
    ref_10.student_id2 as c0, 
    ref_10.student_id2 as c1
  from 
    students as ref_10
  where ref_10.student_id <=
-- 2087770711
 ref_10.student_id), 

jennifer_3 AS (select  
    80 as c0, 
    subq_4.c0 as c1, 
    subq_5.c0 as c2, 
    subq_4.c3 as c3, 
    subq_5.c0 as c4, 
    subq_4.c0 as c5, 
    subq_5.c0 as c6, 
    cast(nullif(subq_4.c1,
      subq_4.c1) as DOUBLE) as c7
  from 
    (select  
            ref_11.student_id2 as c0, 
            ref_11.student_id as c1, 
            ref_11.student_id2 as c2, 
            ref_11.student_id2 as c3
          from 
            students as ref_11
          where ref_11.student_id <>
-- 1026201114
 ref_11.student_id) as subq_4
      inner join (select  
            ref_12.student_id2 as c0
          from 
            students as ref_12
              inner join students as ref_13
              on (ref_13.student_id >
-- 976668784
 ref_12.student_id)
          where (1<>1)) as subq_5
      on ((1=1))
  where subq_4.c1 is not NULL), 

jennifer_4 AS (select  
    subq_6.c0 as c0, 
    subq_6.c0 as c1, 
    subq_6.c0 as c2, 
    (select student_id2 from students)
       as c3, 
    subq_6.c0 as c4, 
    subq_6.c0 as c5
  from 
    (select  
          ref_14.student_id as c0
        from 
          students as ref_14
            left join students as ref_15
            on (ref_14.student_id MOD
-- 1405097218
 ref_14.student_id)
        where ref_14.student_id LIKE
-- 1827946632
 ref_14.student_id) as subq_6
  where subq_6.c0 is NULL), 

jennifer_5 AS (select  
    subq_7.c1 as c0
  from 
    (select  
          ref_16.student_id as c0, 
          ref_16.student_id as c1, 
          93 as c2, 
          ref_16.student_id2 as c3
        from 
          students as ref_16
        where ref_16.student_id LIKE
-- 1827946632
 ref_16.student_id) as subq_7
  where (subq_7.c1 >
-- 976668784
 case when subq_7.c3 LIKE
-- 656184096
 subq_7.c0 then subq_7.c1 else subq_7.c1 end
        ) 
    and (subq_7.c0 MOD
-- 1405097218
 subq_7.c0)), 

jennifer_6 AS (select  
    cast(coalesce(subq_8.c0,
      subq_8.c0) as TEXT) as c0
  from 
    (select  
          case when ref_17.student_id <>
-- 1026201114
 ref_17.student_id then ref_17.student_id2 else ref_17.student_id2 end
             as c0, 
          ref_17.student_id2 as c1, 
          ref_17.student_id as c2
        from 
          students as ref_17
        where (select student_id from students)
             >
-- 976668784
 ref_17.student_id) as subq_8
  where EXISTS (
    select  
        ref_18.student_id as c0, 
        case when (select student_id from students)
               ==
-- 158535326
 (select student_id from students)
               then ref_18.student_id else ref_18.student_id end
           as c1, 
        subq_8.c2 as c2, 
        subq_8.c0 as c3, 
        34 as c4, 
        (select student_id2 from students)
           as c5, 
        subq_8.c1 as c6, 
        87 as c7, 
        ref_18.student_id as c8, 
        subq_8.c0 as c9, 
        ref_18.student_id2 as c10, 
        subq_8.c2 as c11, 
        ref_18.student_id2 as c12, 
        ref_18.student_id2 as c13, 
        subq_8.c1 as c14, 
        subq_8.c1 as c15, 
        (select student_id2 from students)
           as c16, 
        subq_8.c0 as c17, 
        subq_8.c2 as c18, 
        ref_18.student_id2 as c19, 
        ref_18.student_id2 as c20, 
        ref_18.student_id2 as c21, 
        ref_18.student_id as c22, 
        subq_8.c0 as c23, 
        ref_18.student_id as c24, 
        subq_8.c2 as c25, 
        subq_8.c2 as c26, 
        ref_18.student_id2 as c27, 
        subq_8.c0 as c28, 
        subq_8.c2 as c29, 
        subq_8.c2 as c30
      from 
        students as ref_18
      where (1=1)))
select  
    ref_20.c5 as c0, 
    subq_9.c4 as c1, 
    ref_23.c0 as c2, 
    REPLACE
-- 625938445
(
      cast(subq_9.c8 as TEXT),
      cast(case when ref_20.c2 !=
-- 757950880
 ref_20.c1 then ref_22.student_id2 else ref_22.student_id2 end
         as TEXT)) as c3, 
    ref_23.c1 as c4, 
    subq_9.c2 as c5
  from 
    jennifer_6 as ref_19
        inner join jennifer_4 as ref_20
            right join jennifer_2 as ref_21
              inner join students as ref_22
              on (ref_21.c0 LIKE
-- 656184096
 ref_22.student_id)
            on (ref_21.c1 is NULL)
          inner join jennifer_0 as ref_23
          on (((ref_20.c4 MOD
-- 1405097218
 ref_23.c0) 
                or ((ref_20.c5 =
-- 47830643
 ref_20.c2) 
                  or (ref_22.student_id <
-- 891528784
 ref_22.student_id))) 
              or ((ref_22.student_id >
-- 976668784
 (select student_id from students)
                    ) 
                and ((ref_20.c4 MOD
-- 1405097218
 ref_20.c5) 
                  and ((ref_23.c0 >
-- 976668784
 ref_20.c0) 
                    and ((1<>1))))))
        on ((ref_21.c0 LIKE
-- 656184096
 ref_20.c2) 
            and (ref_20.c1 LIKE
-- 1827946632
 (select student_id from students)
                ))
      right join (select  
            25 as c0, 
            ref_24.c1 as c1, 
            ref_24.c1 as c2, 
            (select student_id2 from students)
               as c3, 
            ref_24.c1 as c4, 
            ref_24.c1 as c5, 
            ref_24.c1 as c6, 
            ref_24.c0 as c7, 
            ref_24.c0 as c8
          from 
            jennifer_2 as ref_24
          where (1=1)) as subq_9
      on (((1=1)) 
          and (((ref_20.c0 >=
-- 1991241042
 ref_23.c0) 
              or (EXISTS (
                select  
                    ref_20.c2 as c0, 
                    (select student_id2 from students)
                       as c1
                  from 
                    jennifer_1 as ref_25
                  where ref_23.c1 is not NULL))) 
            or ((ref_20.c1 >=
-- 1991241042
 (select student_id from students)
                  ) 
              or (ref_22.student_id >=
-- 1991241042
 ref_20.c1))))
  where ref_20.c0 <
-- 891528784
 ref_20.c2
