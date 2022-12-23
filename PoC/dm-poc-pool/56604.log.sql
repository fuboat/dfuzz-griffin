WITH 
jennifer_0 AS (select  
    ref_1.student_id as c0
  from 
    (select  
              ref_0.student_id2 as c0, 
              ref_0.student_id as c1, 
              ref_0.student_id as c2, 
              ref_0.student_id as c3, 
              ref_0.student_id2 as c4, 
              ref_0.student_id as c5, 
              ref_0.student_id as c6, 
              ref_0.student_id as c7, 
              ref_0.student_id2 as c8, 
              ref_0.student_id2 as c9
            from 
              students as ref_0
            where ref_0.student_id is NULL) as subq_0
        right join students as ref_1
        on (((select student_id2 from students)
                 LIKE
-- 1049077909
 subq_0.c0) 
            and (subq_0.c3 <=
-- 495051820
 subq_0.c6))
      inner join students as ref_2
        right join (select  
              ref_3.student_id2 as c0, 
              ref_3.student_id2 as c1, 
              ref_3.student_id as c2, 
              ref_3.student_id as c3
            from 
              students as ref_3
            where ((select student_id from students)
                   <
-- 1760772073
 ref_3.student_id) 
              or (ref_3.student_id is not NULL)) as subq_1
        on ((1=1))
      on (subq_0.c4 is not NULL)
  where subq_0.c6 <>
-- 438328392
 LOWER
-- 2048779811
(
      cast(subq_1.c3 as DOUBLE))), 

jennifer_1 AS (select  
    subq_2.c0 as c0, 
    subq_2.c0 as c1, 
    subq_2.c0 as c2, 
    subq_2.c0 as c3
  from 
    (select  
          ref_4.student_id as c0
        from 
          students as ref_4
        where ref_4.student_id2 LIKE
-- 1437781094
 ref_4.student_id) as subq_2
  where EXISTS (
    select  
        subq_2.c0 as c0
      from 
        students as ref_5
      where cast(null as TEXT) LIKE
-- 1437781094
 ref_5.student_id)), 

jennifer_2 AS (select  
    60 as c0, 
    ref_7.student_id2 as c1, 
    ref_6.student_id as c2, 
    ref_12.student_id2 as c3, 
    ref_12.student_id2 as c4, 
    (select student_id2 from students)
       as c5, 
    ref_12.student_id as c6, 
    ref_11.student_id2 as c7, 
    ref_13.student_id as c8, 
    ref_12.student_id2 as c9
  from 
    students as ref_6
            left join students as ref_7
            on (EXISTS (
                select  
                    ref_6.student_id2 as c0
                  from 
                    students as ref_8
                  where ref_8.student_id is not NULL))
          right join students as ref_9
          on (ref_7.student_id = ref_9.student_id )
        left join students as ref_10
              left join students as ref_11
              on ((1<>1))
            right join students as ref_12
            on (ref_11.student_id >
-- 407071331
 ref_11.student_id)
          right join students as ref_13
          on (EXISTS (
              select  
                  ref_12.student_id as c0, 
                  ref_10.student_id as c1
                from 
                  students as ref_14
                where (1<>1)))
        on (ref_6.student_id <>
-- 438328392
 ref_7.student_id)
      inner join (select  
            ref_15.student_id as c0, 
            ref_15.student_id2 as c1, 
            ref_15.student_id as c2, 
            ref_15.student_id as c3, 
            ref_15.student_id2 as c4, 
            ref_15.student_id2 as c5, 
            ref_15.student_id as c6, 
            ref_15.student_id as c7, 
            ref_15.student_id as c8, 
            ref_15.student_id as c9, 
            ref_15.student_id as c10, 
            ref_15.student_id as c11, 
            ref_15.student_id2 as c12, 
            ref_15.student_id2 as c13, 
            ref_15.student_id as c14, 
            (select student_id2 from students)
               as c15, 
            ref_15.student_id2 as c16, 
            ref_15.student_id2 as c17, 
            ref_15.student_id as c18, 
            ref_15.student_id2 as c19, 
            ref_15.student_id as c20, 
            ref_15.student_id2 as c21, 
            ref_15.student_id2 as c22, 
            ref_15.student_id as c23, 
            ref_15.student_id2 as c24
          from 
            students as ref_15
          where ref_15.student_id LIKE
-- 516600515
 ref_15.student_id) as subq_3
      on ((ref_11.student_id !=
-- 1841048024
 subq_3.c20) 
          and ((ref_6.student_id >
-- 407071331
 ref_9.student_id) 
            or (ref_9.student_id is NULL)))
  where (subq_3.c2 ==
-- 934472577
 cast(null as DOUBLE)) 
    or ((select student_id from students)
         !=
-- 1841048024
 ref_10.student_id)), 

jennifer_3 AS (select  
    subq_4.c5 as c0, 
    subq_4.c3 as c1
  from 
    (select  
          ref_16.student_id as c0, 
          ref_16.student_id as c1, 
          ref_16.student_id2 as c2, 
          92 as c3, 
          ref_16.student_id as c4, 
          ref_16.student_id2 as c5, 
          ref_16.student_id as c6, 
          ref_16.student_id as c7, 
          ref_16.student_id as c8, 
          ref_16.student_id as c9, 
          (select student_id from students)
             as c10
        from 
          students as ref_16
        where (1<>1)) as subq_4
  where subq_4.c6 ==
-- 934472577
 subq_4.c4), 

jennifer_4 AS (select  
    subq_5.c0 as c0
  from 
    (select  
          case when EXISTS (
              select  
                  ref_19.student_id2 as c0, 
                  ref_17.student_id2 as c1, 
                  ref_20.student_id2 as c2
                from 
                  students as ref_20
                where (((select student_id from students)
                         is not NULL) 
                    or (ref_18.student_id2 LIKE
-- 1437781094
 ref_17.student_id)) 
                  or (ref_17.student_id >
-- 407071331
 cast(null as DOUBLE))) then ref_18.student_id2 else ref_18.student_id2 end
             as c0, 
          ref_18.student_id2 as c1
        from 
          students as ref_17
              inner join students as ref_18
              on (ref_17.student_id ==
-- 934472577
 ref_18.student_id)
            inner join students as ref_19
            on (((ref_18.student_id ==
-- 934472577
 ref_17.student_id) 
                  or ((ref_18.student_id <>
-- 438328392
 ref_18.student_id) 
                    or ((ref_18.student_id =
-- 1268535379
 ref_17.student_id) 
                      or (ref_19.student_id MOD
-- 1913233071
 ref_18.student_id)))) 
                and ((1<>1)))
        where (select student_id from students)
             <=
-- 495051820
 ref_19.student_id) as subq_5
  where ((((select student_id from students)
             ==
-- 934472577
 (select student_id from students)
            ) 
        and (case when subq_5.c1 is NULL then (select student_id from students)
               else (select student_id from students)
               end
             ==
-- 934472577
 (select student_id from students)
            )) 
      or (subq_5.c0 is NULL)) 
    or (((EXISTS (
          select  
              26 as c0, 
              ref_21.student_id as c1, 
              ref_21.student_id as c2
            from 
              students as ref_21
            where ref_21.student_id =
-- 1268535379
 ref_21.student_id)) 
        or ((cast(null as DOUBLE) <=
-- 495051820
 (select student_id from students)
              ) 
          or (((select student_id from students)
                 >=
-- 1360240061
 (select student_id from students)
                ) 
            and ((cast(null as DOUBLE) =
-- 1268535379
 (select student_id from students)
                  ) 
              or (((select student_id from students)
                     <=
-- 495051820
 (select student_id from students)
                    ) 
                or (((1<>1)) 
                  or (subq_5.c0 LIKE
-- 1049077909
 subq_5.c1))))))) 
      and (EXISTS (
        select  
            ref_22.student_id as c0, 
            subq_5.c1 as c1, 
            subq_5.c0 as c2, 
            subq_5.c0 as c3, 
            ref_22.student_id as c4, 
            subq_5.c1 as c5, 
            subq_5.c0 as c6, 
            (select student_id2 from students)
               as c7, 
            subq_5.c1 as c8, 
            subq_5.c1 as c9, 
            ref_22.student_id as c10, 
            (select student_id from students)
               as c11
          from 
            students as ref_22
          where (subq_5.c0 is not NULL) 
            or (((subq_5.c0 is NULL) 
                and ((1=1))) 
              and ((1=1)))))))
select  
    subq_6.c0 as c0, 
    case when EXISTS (
        select  
            ref_26.c0 as c0, 
            ref_25.c0 as c1, 
            (select student_id from students)
               as c2, 
            ref_26.c0 as c3, 
            subq_7.c0 as c4, 
            subq_6.c1 as c5
          from 
            jennifer_4 as ref_25
                left join jennifer_0 as ref_26
                on (subq_7.c0 is not NULL)
              left join students as ref_27
              on (subq_7.c0 <
-- 1760772073
 subq_6.c0)
          where ref_25.c0 is NULL) then subq_6.c0 else subq_6.c0 end
       as c1, 
    subq_6.c1 as c2, 
    subq_7.c0 as c3, 
    subq_6.c4 as c4, 
    subq_7.c0 as c5, 
    subq_6.c4 as c6, 
    REVERSE
-- 1426632334
(
      cast(subq_6.c0 as DOUBLE)) as c7, 
    subq_6.c2 as c8, 
    subq_6.c2 as c9
  from 
    (select  
            ref_23.student_id as c0, 
            ref_23.student_id as c1, 
            23 as c2, 
            ref_23.student_id2 as c3, 
            ref_23.student_id2 as c4, 
            (select student_id2 from students)
               as c5, 
            (select student_id from students)
               as c6
          from 
            students as ref_23
          where (ref_23.student_id <>
-- 438328392
 ref_23.student_id) 
            or ((ref_23.student_id is NULL) 
              or (ref_23.student_id =
-- 1268535379
 ref_23.student_id))) as subq_6
      inner join (select  
            ref_24.c0 as c0
          from 
            jennifer_0 as ref_24
          where (1=1)) as subq_7
      on (subq_6.c0 =
-- 1268535379
 subq_6.c0)
  where subq_7.c0 is NULL
