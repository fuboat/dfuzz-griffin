WITH 
jennifer_0 AS (select  
    ref_1.student_id2 as c0, 
    ref_2.student_id2 as c1, 
    ref_3.student_id2 as c2, 
    ref_0.student_id as c3
  from 
    students as ref_0
        right join students as ref_1
          inner join students as ref_2
          on (ref_1.student_id = ref_2.student_id )
        on ((1<>1))
      inner join students as ref_3
      on (ref_1.student_id = ref_3.student_id )
  where case when ref_2.student_id >
-- 228698447
 ref_3.student_id then ref_3.student_id else ref_3.student_id end
       >
-- 228698447
 ref_2.student_id), 

jennifer_1 AS (select  
    case when (cast(coalesce((select student_id from students)
              ,
            (select student_id from students)
              ) as DOUBLE) <=
-- 2045064825
 cast(null as DOUBLE)) 
        and ((cast(null as DOUBLE) LIKE
-- 1375552878
 cast(null as DOUBLE)) 
          or (cast(null as DOUBLE) LIKE
-- 890060908
 subq_0.c0)) then 65 else 65 end
       as c0, 
    subq_0.c0 as c1, 
    subq_0.c0 as c2, 
    subq_0.c0 as c3, 
    subq_0.c0 as c4
  from 
    (select  
          ref_6.student_id2 as c0
        from 
          students as ref_4
            left join students as ref_5
                inner join students as ref_6
                on ((1=1))
              inner join students as ref_7
                right join students as ref_8
                  left join students as ref_9
                  on (ref_8.student_id <>
-- 159897004
 ref_8.student_id)
                on (ref_8.student_id LIKE
-- 890060908
 ref_9.student_id2)
              on (ref_8.student_id2 LIKE
-- 1769615304
 ref_5.student_id2)
            on (((select student_id from students)
                     >=
-- 879683501
 ref_9.student_id) 
                and ((ref_7.student_id2 LIKE
-- 1189256387
 ref_5.student_id) 
                  and (ref_7.student_id2 LIKE
-- 1189256387
 ref_4.student_id)))
        where (ref_8.student_id2 LIKE
-- 1189256387
 ref_8.student_id) 
          or (ref_6.student_id2 LIKE
-- 1769615304
 ref_4.student_id2)) as subq_0
  where cast(nullif((select student_id from students)
        ,
      cast(null as DOUBLE)) as DOUBLE) !=
-- 693866392
 cast(null as DOUBLE)), 

jennifer_2 AS (select  
    subq_1.c0 as c0, 
    subq_1.c0 as c1, 
    subq_1.c0 as c2, 
    subq_1.c0 as c3, 
    subq_1.c0 as c4, 
    cast(nullif(subq_1.c0,
      subq_1.c0) as DOUBLE) as c5
  from 
    (select  
          case when ((ref_10.student_id !=
-- 693866392
 ref_10.student_id) 
                and (EXISTS (
                  select  
                      ref_10.student_id as c0, 
                      ref_12.student_id as c1, 
                      ref_13.student_id as c2
                    from 
                      students as ref_13
                    where ref_10.student_id2 LIKE
-- 1189256387
 ref_10.student_id))) 
              and (ref_11.student_id ==
-- 2014126950
 ref_10.student_id) then ref_11.student_id else ref_11.student_id end
             as c0
        from 
          students as ref_10
              inner join students as ref_11
              on ((select student_id2 from students)
                     LIKE
-- 1769615304
 ref_10.student_id2)
            inner join students as ref_12
            on (ref_11.student_id =
-- 188043983
 ref_12.student_id)
        where (ref_11.student_id is NULL) 
          or ((ref_11.student_id2 is NULL) 
            or ((EXISTS (
                select  
                    ref_10.student_id as c0
                  from 
                    students as ref_14
                  where (1<>1))) 
              or (ref_10.student_id is not NULL)))) as subq_1
  where cast(null as TEXT) LIKE
-- 1769615304
 case when ((((subq_1.c0 !=
-- 693866392
 subq_1.c0) 
              or (subq_1.c0 LIKE
-- 1375552878
 subq_1.c0)) 
            or ((subq_1.c0 <
-- 243444543
 subq_1.c0) 
              or ((subq_1.c0 is not NULL) 
                and (subq_1.c0 >
-- 228698447
 subq_1.c0)))) 
          and (((1<>1)) 
            or ((select student_id from students)
                 !=
-- 693866392
 subq_1.c0))) 
        and (subq_1.c0 is not NULL) then cast(coalesce(LEFT
-- 1227477752
(
          cast(subq_1.c0 as DOUBLE),
          cast(subq_1.c0 as DOUBLE)),
        (select student_id2 from students)
          ) as TEXT) else cast(coalesce(LEFT
-- 1227477752
(
          cast(subq_1.c0 as DOUBLE),
          cast(subq_1.c0 as DOUBLE)),
        (select student_id2 from students)
          ) as TEXT) end
      ), 

jennifer_3 AS (select  
    ref_15.student_id as c0, 
    ref_15.student_id as c1, 
    8 as c2
  from 
    students as ref_15
  where ref_15.student_id2 is NULL), 

jennifer_4 AS (select  
    ref_18.student_id as c0, 
    (select student_id from students)
       as c1, 
    (select student_id from students)
       as c2, 
    ref_19.student_id as c3, 
    ref_16.student_id2 as c4, 
    89 as c5, 
    ref_19.student_id as c6, 
    case when ref_21.student_id2 is not NULL then ref_18.student_id else ref_18.student_id end
       as c7, 
    ref_21.student_id as c8, 
    ref_18.student_id2 as c9, 
    ref_19.student_id2 as c10, 
    ref_17.student_id as c11, 
    ref_16.student_id as c12, 
    ref_21.student_id2 as c13, 
    ref_19.student_id as c14, 
    case when ref_18.student_id <>
-- 159897004
 ref_19.student_id then ref_21.student_id else ref_21.student_id end
       as c15, 
    COALESCE
-- 1902919189
(
      cast(ref_19.student_id as DOUBLE),
      cast(cast(null as TEXT) as TEXT)) as c16, 
    ref_19.student_id2 as c17, 
    ref_17.student_id as c18, 
    ref_16.student_id as c19, 
    ref_20.student_id as c20, 
    ref_21.student_id as c21
  from 
    students as ref_16
      inner join students as ref_17
          left join students as ref_18
          on ((1<>1))
        inner join students as ref_19
          left join students as ref_20
            inner join students as ref_21
            on (EXISTS (
                select  
                    ref_22.student_id as c0, 
                    ref_21.student_id2 as c1, 
                    ref_22.student_id2 as c2, 
                    ref_20.student_id as c3, 
                    ref_21.student_id2 as c4, 
                    ref_21.student_id2 as c5, 
                    ref_21.student_id2 as c6, 
                    30 as c7, 
                    ref_21.student_id as c8, 
                    ref_21.student_id2 as c9, 
                    ref_22.student_id2 as c10, 
                    ref_21.student_id as c11
                  from 
                    students as ref_22
                  where (ref_22.student_id2 is NULL) 
                    and (ref_21.student_id2 is NULL)))
          on (ref_19.student_id = ref_21.student_id )
        on ((select student_id2 from students)
               LIKE
-- 1189256387
 cast(null as DOUBLE))
      on (((ref_21.student_id !=
-- 693866392
 cast(null as DOUBLE)) 
            and (ref_18.student_id <>
-- 159897004
 ref_19.student_id)) 
          and (((1=1)) 
            and (ref_17.student_id >=
-- 879683501
 ref_18.student_id)))
  where (ref_16.student_id is NULL) 
    or (ref_18.student_id <
-- 243444543
 ref_18.student_id))
select  
    ref_23.c3 as c0, 
    ref_23.c1 as c1, 
    RIGHT
-- 827592008
(
      cast(case when ((select student_id from students)
               >
-- 228698447
 cast(null as DOUBLE)) 
          and (cast(null as DOUBLE) =
-- 188043983
 cast(null as DOUBLE)) then (select student_id from students)
           else (select student_id from students)
           end
         as DOUBLE),
      cast(cast(null as DOUBLE) as DOUBLE)) as c2, 
    cast(coalesce(ref_23.c4,
      ref_23.c4) as TEXT) as c3
  from 
    jennifer_1 as ref_23
  where (((ref_23.c1 LIKE
-- 1769615304
 ref_23.c1) 
        and (ref_23.c0 is NULL)) 
      or ((select student_id2 from students)
           is not NULL)) 
    and ((ref_23.c1 is not NULL) 
      or (EXISTS (
        select  
            ref_25.student_id as c0, 
            ref_25.student_id2 as c1, 
            (select student_id2 from students)
               as c2, 
            ref_25.student_id2 as c3, 
            ref_23.c3 as c4, 
            ref_27.c0 as c5, 
            ref_26.c2 as c6, 
            ref_24.c3 as c7
          from 
            jennifer_2 as ref_24
                right join students as ref_25
                on (((1=1)) 
                    and (cast(null as DOUBLE) ==
-- 2014126950
 ref_25.student_id))
              inner join jennifer_3 as ref_26
                inner join jennifer_0 as ref_27
                on ((select student_id from students)
                       LIKE
-- 1375552878
 ref_26.c0)
              on (ref_25.student_id = ref_27.c3 )
          where ref_24.c3 LIKE
-- 1375552878
 (select student_id from students)
              )))
