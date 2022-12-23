WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c1 as c1, 
    case when EXISTS (
        select  
            (select student_id2 from students)
               as c0, 
            ref_6.student_id as c1, 
            (select student_id2 from students)
               as c2, 
            subq_0.c0 as c3, 
            ref_8.student_id2 as c4, 
            ref_8.student_id as c5, 
            47 as c6, 
            ref_8.student_id2 as c7, 
            ref_6.student_id as c8, 
            ref_7.student_id as c9, 
            ref_7.student_id2 as c10, 
            ref_8.student_id2 as c11, 
            ref_7.student_id as c12
          from 
            students as ref_6
                left join students as ref_7
                on (ref_7.student_id <=
-- 2087770711
 subq_0.c1)
              inner join students as ref_8
              on (ref_8.student_id MOD
-- 1405097218
 subq_0.c1)
          where ref_8.student_id is NULL) then subq_0.c1 else subq_0.c1 end
       as c2, 
    subq_0.c1 as c3
  from 
    (select  
          ref_3.student_id2 as c0, 
          case when EXISTS (
              select  
                  ref_5.student_id as c0, 
                  ref_4.student_id2 as c1, 
                  ref_2.student_id2 as c2, 
                  (select student_id from students)
                     as c3, 
                  (select student_id from students)
                     as c4, 
                  ref_3.student_id as c5, 
                  ref_5.student_id2 as c6, 
                  ref_4.student_id as c7, 
                  ref_4.student_id as c8, 
                  ref_3.student_id as c9, 
                  ref_0.student_id as c10, 
                  ref_5.student_id2 as c11, 
                  ref_3.student_id as c12, 
                  ref_4.student_id as c13, 
                  ref_2.student_id2 as c14, 
                  ref_0.student_id2 as c15, 
                  ref_0.student_id as c16, 
                  ref_2.student_id2 as c17, 
                  ref_5.student_id2 as c18, 
                  ref_4.student_id as c19, 
                  ref_1.student_id2 as c20, 
                  ref_4.student_id as c21, 
                  ref_1.student_id2 as c22, 
                  ref_1.student_id as c23, 
                  ref_5.student_id2 as c24, 
                  ref_5.student_id as c25, 
                  ref_0.student_id as c26, 
                  ref_5.student_id as c27, 
                  ref_4.student_id as c28, 
                  ref_1.student_id2 as c29, 
                  ref_0.student_id2 as c30, 
                  ref_3.student_id2 as c31, 
                  ref_1.student_id2 as c32, 
                  ref_0.student_id2 as c33, 
                  ref_4.student_id as c34, 
                  ref_1.student_id as c35, 
                  ref_2.student_id2 as c36, 
                  ref_5.student_id2 as c37, 
                  30 as c38, 
                  ref_5.student_id as c39, 
                  ref_4.student_id as c40
                from 
                  students as ref_5
                where (ref_5.student_id2 LIKE
-- 1255251761
 (select student_id2 from students)
                      ) 
                  or (ref_0.student_id ==
-- 158535326
 ref_0.student_id)) then ref_1.student_id else ref_1.student_id end
             as c1
        from 
          students as ref_0
                  right join students as ref_1
                  on (ref_0.student_id >=
-- 1991241042
 ref_1.student_id)
                inner join students as ref_2
                on (ref_0.student_id is NULL)
              left join students as ref_3
              on ((1=1))
            right join students as ref_4
            on (80 is NULL)
        where (select student_id from students)
             MOD
-- 1405097218
 ref_3.student_id) as subq_0
  where (EXISTS (
      select  
          ref_10.student_id2 as c0, 
          ref_9.student_id2 as c1, 
          ref_10.student_id2 as c2, 
          subq_0.c0 as c3, 
          ref_9.student_id as c4, 
          subq_0.c1 as c5, 
          (select student_id from students)
             as c6
        from 
          students as ref_9
            inner join students as ref_10
            on (ref_9.student_id ==
-- 158535326
 ref_10.student_id)
        where (1<>1))) 
    or (subq_0.c1 <=
-- 2087770711
 subq_0.c1)), 

jennifer_1 AS (select  
    ref_13.student_id2 as c0, 
    ref_13.student_id2 as c1, 
    ref_18.student_id as c2, 
    ref_15.student_id as c3, 
    70 as c4, 
    ref_19.student_id as c5, 
    ref_17.student_id as c6, 
    case when ((cast(null as DOUBLE) <
-- 891528784
 ref_23.student_id) 
          or (ref_23.student_id !=
-- 757950880
 ref_17.student_id)) 
        or (ref_15.student_id ==
-- 158535326
 ref_22.student_id) then ref_11.student_id2 else ref_11.student_id2 end
       as c7, 
    (select student_id from students)
       as c8, 
    cast(nullif(ref_12.student_id,
      ref_18.student_id) as DOUBLE) as c9, 
    97 as c10
  from 
    students as ref_11
          inner join students as ref_12
              right join students as ref_13
              on ((EXISTS (
                    select  
                        ref_12.student_id as c0
                      from 
                        students as ref_14
                      where (ref_12.student_id LIKE
-- 1827946632
 ref_13.student_id) 
                        or (ref_12.student_id =
-- 47830643
 ref_14.student_id))) 
                  or ((1<>1)))
            inner join students as ref_15
                inner join students as ref_16
                on (((select student_id from students)
                         LIKE
-- 1827946632
 cast(null as DOUBLE)) 
                    or (cast(null as DOUBLE) =
-- 47830643
 ref_15.student_id))
              inner join students as ref_17
                right join students as ref_18
                on (ref_17.student_id <>
-- 1026201114
 ref_18.student_id)
              on (ref_16.student_id <>
-- 1026201114
 ref_17.student_id)
            on (ref_12.student_id = ref_16.student_id )
          on ((ref_11.student_id >
-- 976668784
 ref_16.student_id) 
              or (ref_17.student_id is not NULL))
        left join students as ref_19
                inner join students as ref_20
                on (ref_19.student_id >
-- 976668784
 ref_20.student_id)
              right join students as ref_21
              on (ref_20.student_id = ref_21.student_id )
            inner join students as ref_22
            on ((select student_id from students)
                   LIKE
-- 1827946632
 ref_21.student_id)
          left join students as ref_23
          on (EXISTS (
              select  
                  ref_22.student_id2 as c0, 
                  ref_20.student_id as c1, 
                  ref_20.student_id2 as c2, 
                  ref_23.student_id as c3, 
                  ref_24.student_id as c4
                from 
                  students as ref_24
                where ref_23.student_id ==
-- 158535326
 ref_22.student_id))
        on ((ref_13.student_id >=
-- 1991241042
 ref_11.student_id) 
            or (((1<>1)) 
              or (ref_16.student_id >=
-- 1991241042
 ref_22.student_id)))
      inner join students as ref_25
        inner join students as ref_26
        on ((1=1))
      on (ref_22.student_id is NULL)
  where (1=1))
select  
    (select student_id2 from students)
       as c0, 
    case when subq_1.c0 !=
-- 757950880
 (select student_id from students)
           then subq_1.c0 else subq_1.c0 end
       as c1, 
    subq_1.c0 as c2, 
    subq_1.c0 as c3, 
    subq_1.c0 as c4, 
    subq_1.c0 as c5, 
    subq_1.c0 as c6, 
    subq_1.c0 as c7, 
    subq_1.c0 as c8, 
    subq_1.c0 as c9, 
    case when subq_1.c0 LIKE
-- 1827946632
 subq_1.c0 then cast(coalesce((select student_id from students)
          ,
        subq_1.c0) as DOUBLE) else cast(coalesce((select student_id from students)
          ,
        subq_1.c0) as DOUBLE) end
       as c10, 
    case when subq_1.c0 LIKE
-- 1827946632
 subq_1.c0 then subq_1.c0 else subq_1.c0 end
       as c11, 
    DEGREES
-- 1573177440
(
      cast(subq_1.c0 as DOUBLE)) as c12, 
    subq_1.c0 as c13, 
    subq_1.c0 as c14, 
    subq_1.c0 as c15, 
    subq_1.c0 as c16, 
    subq_1.c0 as c17, 
    subq_1.c0 as c18, 
    subq_1.c0 as c19, 
    subq_1.c0 as c20, 
    subq_1.c0 as c21, 
    case when EXISTS (
        select  
            ref_31.student_id as c0, 
            ref_31.student_id2 as c1, 
            ref_31.student_id2 as c2, 
            ref_29.student_id as c3, 
            ref_31.student_id2 as c4, 
            ref_30.student_id as c5
          from 
            students as ref_29
                inner join students as ref_30
                on (ref_30.student_id2 LIKE
-- 1255251761
 ref_29.student_id2)
              right join students as ref_31
              on ((cast(null as DOUBLE) !=
-- 757950880
 ref_30.student_id) 
                  and (EXISTS (
                    select  
                        ref_30.student_id as c0, 
                        subq_1.c0 as c1, 
                        ref_32.c3 as c2, 
                        ref_29.student_id as c3, 
                        ref_31.student_id2 as c4, 
                        ref_31.student_id2 as c5, 
                        ref_31.student_id as c6, 
                        ref_29.student_id as c7
                      from 
                        jennifer_0 as ref_32
                      where ((1<>1)) 
                        and (ref_29.student_id <>
-- 1026201114
 ref_30.student_id))))
          where subq_1.c0 =
-- 47830643
 ref_30.student_id) then (select student_id from students)
         else (select student_id from students)
         end
       as c22, 
    cast(nullif(subq_1.c0,
      subq_1.c0) as DOUBLE) as c23, 
    subq_1.c0 as c24, 
    subq_1.c0 as c25, 
    subq_1.c0 as c26, 
    subq_1.c0 as c27, 
    subq_1.c0 as c28, 
    subq_1.c0 as c29, 
    subq_1.c0 as c30
  from 
    (select  
          ref_27.student_id as c0
        from 
          students as ref_27
            left join students as ref_28
            on ((1<>1))
        where ref_28.student_id >=
-- 1991241042
 ref_28.student_id) as subq_1
  where subq_1.c0 MOD
-- 1405097218
 subq_1.c0
