WITH 
jennifer_0 AS (select  
    subq_1.c0 as c0, 
    subq_1.c0 as c1, 
    64 as c2, 
    subq_1.c0 as c3, 
    subq_0.c1 as c4, 
    subq_0.c3 as c5, 
    subq_0.c1 as c6, 
    subq_1.c0 as c7
  from 
    (select  
            ref_0.student_id2 as c0, 
            ref_0.student_id as c1, 
            ref_1.student_id2 as c2, 
            (select student_id from students)
               as c3
          from 
            students as ref_0
              inner join students as ref_1
              on (ref_0.student_id = ref_1.student_id )
          where ref_1.student_id >
-- 977987422
 ref_0.student_id) as subq_0
      inner join (select  
            ref_2.student_id2 as c0
          from 
            students as ref_2
          where ref_2.student_id >=
-- 498900178
 ref_2.student_id) as subq_1
      on (subq_0.c3 >
-- 977987422
 subq_0.c3)
  where subq_0.c1 MOD
-- 2093428923
 cast(null as DOUBLE)), 

jennifer_1 AS (select  
    case when subq_2.c0 <>
-- 2052854602
 subq_2.c0 then subq_2.c0 else subq_2.c0 end
       as c0, 
    CONCAT_WS
-- 1385006734
(
      cast(subq_2.c0 as DOUBLE),
      cast(subq_2.c0 as DOUBLE)) as c1, 
    subq_2.c0 as c2, 
    subq_2.c0 as c3, 
    subq_2.c0 as c4, 
    case when (1<>1) then subq_2.c0 else subq_2.c0 end
       as c5, 
    subq_2.c0 as c6, 
    subq_2.c0 as c7
  from 
    (select  
          case when ((ref_3.student_id <
-- 2008572202
 ref_3.student_id) 
                and ((ref_3.student_id =
-- 195958573
 ref_3.student_id) 
                  and (EXISTS (
                    select  
                        ref_3.student_id2 as c0, 
                        ref_3.student_id as c1, 
                        ref_4.student_id2 as c2, 
                        ref_3.student_id2 as c3, 
                        ref_4.student_id as c4, 
                        ref_3.student_id2 as c5, 
                        ref_3.student_id2 as c6, 
                        ref_4.student_id as c7, 
                        ref_3.student_id2 as c8, 
                        ref_4.student_id2 as c9, 
                        ref_3.student_id as c10, 
                        ref_3.student_id as c11, 
                        ref_4.student_id as c12, 
                        ref_3.student_id2 as c13
                      from 
                        students as ref_4
                      where ref_3.student_id2 LIKE
-- 650376838
 ref_3.student_id)))) 
              and (ref_3.student_id >=
-- 498900178
 ref_3.student_id) then ref_3.student_id else ref_3.student_id end
             as c0
        from 
          students as ref_3
        where (ref_3.student_id is not NULL) 
          and ((1<>1))) as subq_2
  where ((subq_2.c0 !=
-- 829056151
 subq_2.c0) 
      and (subq_2.c0 LIKE
-- 369618236
 cast(coalesce(cast(null as TEXT),
          (select student_id2 from students)
            ) as TEXT))) 
    and (cast(null as TEXT) LIKE
-- 650376838
 case when (subq_2.c0 is not NULL) 
          and (subq_2.c0 ==
-- 299872531
 subq_2.c0) then subq_2.c0 else subq_2.c0 end
        ))
select  
    ref_6.c7 as c0, 
    subq_3.c0 as c1, 
    ref_8.student_id2 as c2, 
    COALESCE
-- 462166488
(
      cast(ref_8.student_id as DOUBLE),
      cast(ref_5.c5 as DOUBLE)) as c3, 
    ref_8.student_id2 as c4, 
    ref_6.c4 as c5, 
    ref_8.student_id as c6, 
    ref_8.student_id as c7, 
    ref_6.c4 as c8, 
    ref_6.c3 as c9, 
    UPPER
-- 700975927
(
      cast(cast(coalesce(ref_6.c0,
        ref_6.c0) as TEXT) as TEXT)) as c10, 
    ref_9.c0 as c11, 
    59 as c12, 
    57 as c13, 
    ref_6.c0 as c14, 
    ref_7.student_id as c15, 
    ref_7.student_id2 as c16, 
    ref_5.c0 as c17, 
    ref_7.student_id2 as c18, 
    subq_3.c1 as c19, 
    ref_8.student_id as c20, 
    89 as c21, 
    ref_5.c1 as c22, 
    ref_6.c6 as c23, 
    ref_10.student_id2 as c24, 
    (select student_id from students)
       as c25, 
    ref_6.c3 as c26, 
    ref_11.student_id2 as c27, 
    16 as c28
  from 
    jennifer_1 as ref_5
          left join jennifer_0 as ref_6
            left join students as ref_7
                inner join students as ref_8
                on (ref_8.student_id >=
-- 498900178
 (select student_id from students)
                      )
              inner join jennifer_1 as ref_9
                left join students as ref_10
                on ((ref_9.c6 <>
-- 2052854602
 (select student_id from students)
                        ) 
                    or (ref_10.student_id >
-- 977987422
 ref_9.c4))
              on ((1<>1))
            on ((1=1))
          on (ref_5.c3 = ref_7.student_id )
        right join students as ref_11
        on ((((ref_9.c0 <
-- 2008572202
 ref_5.c2) 
                and (ref_11.student_id2 is not NULL)) 
              or (ref_11.student_id >
-- 977987422
 ref_8.student_id)) 
            or ((select student_id from students)
                 MOD
-- 2093428923
 ref_9.c7))
      right join (select  
            ref_12.c6 as c0, 
            ref_12.c1 as c1, 
            ref_12.c2 as c2
          from 
            jennifer_0 as ref_12
          where cast(null as DOUBLE) =
-- 195958573
 ref_12.c4) as subq_3
      on (ref_6.c0 LIKE
-- 650376838
 ref_9.c7)
  where ref_5.c7 <>
-- 2052854602
 (select student_id from students)
      
