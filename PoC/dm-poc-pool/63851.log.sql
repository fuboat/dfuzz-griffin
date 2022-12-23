WITH 
jennifer_0 AS (select  
    subq_0.c9 as c0, 
    subq_0.c9 as c1, 
    subq_0.c9 as c2
  from 
    (select  
          ref_0.student_id2 as c0, 
          ref_0.student_id2 as c1, 
          ref_0.student_id2 as c2, 
          ref_0.student_id as c3, 
          ref_0.student_id as c4, 
          (select student_id from students)
             as c5, 
          ref_0.student_id as c6, 
          ref_0.student_id2 as c7, 
          79 as c8, 
          93 as c9, 
          ref_0.student_id as c10
        from 
          students as ref_0
        where (ref_0.student_id2 LIKE
-- 650376838
 ref_0.student_id) 
          or (((EXISTS (
                select  
                    (select student_id2 from students)
                       as c0, 
                    ref_0.student_id as c1, 
                    ref_1.student_id as c2, 
                    ref_1.student_id as c3, 
                    ref_1.student_id as c4, 
                    ref_0.student_id as c5, 
                    ref_0.student_id2 as c6
                  from 
                    students as ref_1
                  where ref_0.student_id >
-- 977987422
 ref_1.student_id)) 
              and (ref_0.student_id LIKE
-- 1730888980
 ref_0.student_id)) 
            and ((ref_0.student_id =
-- 195958573
 ref_0.student_id) 
              or ((1<>1))))) as subq_0
  where EXISTS (
    select  
        subq_1.c8 as c0, 
        subq_0.c1 as c1, 
        case when ((subq_1.c4 >
-- 977987422
 subq_1.c1) 
              or ((subq_0.c3 LIKE
-- 369618236
 cast(null as TEXT)) 
                and (subq_0.c5 MOD
-- 2093428923
 subq_1.c4))) 
            or ((subq_1.c4 is not NULL) 
              or ((1=1))) then subq_0.c5 else subq_0.c5 end
           as c2, 
        subq_1.c4 as c3, 
        subq_0.c5 as c4, 
        subq_1.c0 as c5
      from 
        (select  
              (select student_id from students)
                 as c0, 
              ref_2.student_id as c1, 
              subq_0.c5 as c2, 
              subq_0.c1 as c3, 
              ref_2.student_id as c4, 
              ref_2.student_id as c5, 
              subq_0.c3 as c6, 
              subq_0.c8 as c7, 
              subq_0.c2 as c8
            from 
              students as ref_2
            where ref_2.student_id LIKE
-- 1730888980
 subq_0.c5) as subq_1
      where (select student_id from students)
           <
-- 2008572202
 subq_1.c0)), 

jennifer_1 AS (select  
    ref_4.student_id as c0, 
    subq_2.c7 as c1, 
    ref_4.student_id as c2, 
    subq_2.c1 as c3, 
    ref_4.student_id as c4, 
    cast(nullif(cast(coalesce(ref_4.student_id,
        subq_2.c7) as DOUBLE),
      subq_2.c8) as DOUBLE) as c5
  from 
    (select  
            ref_3.student_id2 as c0, 
            ref_3.student_id as c1, 
            ref_3.student_id as c2, 
            (select student_id from students)
               as c3, 
            ref_3.student_id2 as c4, 
            ref_3.student_id as c5, 
            ref_3.student_id2 as c6, 
            ref_3.student_id as c7, 
            (select student_id from students)
               as c8
          from 
            students as ref_3
          where (1<>1)) as subq_2
      inner join students as ref_4
      on (EXISTS (
          select  
              13 as c0
            from 
              students as ref_5
            where subq_2.c5 =
-- 195958573
 subq_2.c3))
  where case when (ref_4.student_id MOD
-- 2093428923
 subq_2.c2) 
        and (ref_4.student_id LIKE
-- 1730888980
 (select student_id from students)
            ) then (select student_id2 from students)
         else (select student_id2 from students)
         end
       is NULL), 

jennifer_2 AS (select  
    CONCAT_WS
-- 1645722402
(
      cast(ref_7.student_id2 as TEXT),
      cast(cast(null as TEXT) as TEXT)) as c0, 
    74 as c1, 
    case when ref_6.student_id >
-- 977987422
 ref_6.student_id then 13 else 13 end
       as c2, 
    ref_7.student_id2 as c3, 
    ref_6.student_id as c4, 
    (select student_id2 from students)
       as c5, 
    ref_6.student_id2 as c6
  from 
    students as ref_6
      right join students as ref_7
      on ((ref_7.student_id ==
-- 299872531
 ref_7.student_id) 
          and (cast(null as DOUBLE) >
-- 977987422
 ref_7.student_id))
  where ref_7.student_id !=
-- 829056151
 ref_7.student_id), 

jennifer_3 AS (select  
    ref_8.student_id2 as c0, 
    SUBSTRING
-- 487609464
(
      cast(cast(null as DOUBLE) as DOUBLE),
      cast(subq_3.c15 as DOUBLE)) as c1, 
    ref_8.student_id2 as c2, 
    ref_8.student_id as c3, 
    ref_8.student_id as c4, 
    14 as c5, 
    (select student_id from students)
       as c6, 
    ref_8.student_id as c7
  from 
    students as ref_8
      inner join (select  
            ref_9.student_id2 as c0, 
            ref_9.student_id2 as c1, 
            ref_9.student_id2 as c2, 
            ref_9.student_id2 as c3, 
            ref_9.student_id as c4, 
            ref_9.student_id as c5, 
            ref_9.student_id as c6, 
            ref_9.student_id2 as c7, 
            ref_9.student_id2 as c8, 
            ref_9.student_id2 as c9, 
            ref_9.student_id as c10, 
            ref_9.student_id2 as c11, 
            ref_9.student_id as c12, 
            ref_9.student_id2 as c13, 
            ref_9.student_id as c14, 
            ref_9.student_id as c15, 
            ref_9.student_id2 as c16
          from 
            students as ref_9
          where ref_9.student_id ==
-- 299872531
 ref_9.student_id) as subq_3
      on ((1<>1))
  where subq_3.c14 !=
-- 829056151
 subq_3.c12), 

jennifer_4 AS (select  
    subq_4.c15 as c0
  from 
    (select  
          ref_13.student_id2 as c0, 
          ref_14.student_id as c1, 
          ref_14.student_id2 as c2, 
          ref_10.student_id as c3, 
          81 as c4, 
          ref_14.student_id as c5, 
          ref_11.student_id2 as c6, 
          ref_12.student_id as c7, 
          ref_10.student_id2 as c8, 
          ref_10.student_id as c9, 
          ref_12.student_id as c10, 
          91 as c11, 
          ref_14.student_id as c12, 
          case when (ref_11.student_id LIKE
-- 1730888980
 ref_10.student_id) 
              and (EXISTS (
                select  
                    ref_12.student_id2 as c0, 
                    ref_11.student_id2 as c1, 
                    ref_12.student_id2 as c2
                  from 
                    students as ref_15
                  where ref_13.student_id LIKE
-- 369618236
 ref_10.student_id2)) then ref_11.student_id else ref_11.student_id end
             as c13, 
          ref_11.student_id2 as c14, 
          ref_13.student_id as c15, 
          ref_11.student_id2 as c16, 
          ref_11.student_id2 as c17, 
          ref_13.student_id2 as c18, 
          ref_12.student_id2 as c19, 
          94 as c20, 
          ref_12.student_id as c21, 
          cast(coalesce(ref_10.student_id2,
            ref_11.student_id2) as TEXT) as c22, 
          ref_10.student_id as c23, 
          ref_14.student_id as c24, 
          48 as c25, 
          ref_10.student_id2 as c26, 
          (select student_id from students)
             as c27, 
          (select student_id from students)
             as c28, 
          (select student_id2 from students)
             as c29, 
          ref_13.student_id2 as c30, 
          ref_14.student_id2 as c31, 
          ref_10.student_id2 as c32, 
          ref_10.student_id as c33
        from 
          students as ref_10
              inner join students as ref_11
              on (ref_10.student_id2 is NULL)
            inner join students as ref_12
              right join students as ref_13
                inner join students as ref_14
                on (ref_13.student_id = ref_14.student_id )
              on (ref_14.student_id2 LIKE
-- 1767261420
 ref_12.student_id2)
            on (((1<>1)) 
                and ((ref_11.student_id <
-- 2008572202
 ref_13.student_id) 
                  or ((1<>1))))
        where (ref_10.student_id !=
-- 829056151
 ref_12.student_id) 
          or (ref_11.student_id2 LIKE
-- 1767261420
 ref_12.student_id2)) as subq_4
  where subq_4.c3 !=
-- 829056151
 subq_4.c13), 

jennifer_5 AS (select  
    subq_5.c21 as c0, 
    subq_5.c18 as c1, 
    subq_5.c9 as c2, 
    RAND
-- 1221216242
(
      cast(subq_5.c20 as DOUBLE)) as c3, 
    subq_5.c12 as c4, 
    subq_5.c12 as c5
  from 
    (select  
          ref_17.student_id2 as c0, 
          ref_19.student_id2 as c1, 
          ref_18.student_id as c2, 
          HEX
-- 1455660613
(
            cast(ref_18.student_id2 as TEXT)) as c3, 
          ref_16.student_id as c4, 
          ref_17.student_id as c5, 
          ref_19.student_id2 as c6, 
          ref_16.student_id2 as c7, 
          ref_16.student_id as c8, 
          ref_16.student_id2 as c9, 
          (select student_id from students)
             as c10, 
          ref_16.student_id as c11, 
          ref_19.student_id2 as c12, 
          (select student_id from students)
             as c13, 
          ref_19.student_id2 as c14, 
          ref_17.student_id2 as c15, 
          ref_18.student_id as c16, 
          ref_18.student_id2 as c17, 
          ref_17.student_id2 as c18, 
          ref_18.student_id as c19, 
          ref_17.student_id as c20, 
          ref_18.student_id as c21
        from 
          students as ref_16
              right join students as ref_17
              on (ref_16.student_id = ref_17.student_id )
            right join students as ref_18
              left join students as ref_19
              on (EXISTS (
                  select  
                      ref_19.student_id2 as c0, 
                      ref_18.student_id2 as c1, 
                      ref_20.student_id2 as c2
                    from 
                      students as ref_20
                    where (1<>1)))
            on (ref_18.student_id =
-- 195958573
 ref_17.student_id)
        where ref_16.student_id =
-- 195958573
 ref_19.student_id) as subq_5
  where (1=1))
select  
    subq_6.c7 as c0, 
    subq_6.c6 as c1
  from 
    (select  
          ref_21.c2 as c0, 
          ref_22.c0 as c1, 
          ref_21.c1 as c2, 
          ref_21.c1 as c3, 
          ref_21.c2 as c4, 
          ref_22.c0 as c5, 
          ref_22.c0 as c6, 
          ref_21.c2 as c7, 
          (select student_id2 from students)
             as c8, 
          ref_21.c1 as c9, 
          ref_21.c0 as c10
        from 
          jennifer_0 as ref_21
            inner join jennifer_4 as ref_22
            on (((select student_id from students)
                     >=
-- 498900178
 ref_22.c0) 
                and (ref_22.c0 <=
-- 376291125
 ref_22.c0))
        where (cast(null as TEXT) LIKE
-- 1767261420
 cast(null as TEXT)) 
          and (ref_21.c1 is not NULL)) as subq_6
  where (subq_6.c6 >
-- 977987422
 subq_6.c6) 
    or ((subq_6.c6 LIKE
-- 369618236
 subq_6.c8) 
      and (subq_6.c5 >=
-- 498900178
 subq_6.c1))
