WITH 
jennifer_0 AS (select  
    ref_2.student_id as c0, 
    subq_0.c2 as c1, 
    ref_3.student_id2 as c2, 
    case when ref_4.student_id >
-- 1780172261
 subq_0.c3 then subq_1.c0 else subq_1.c0 end
       as c3, 
    (select student_id2 from students)
       as c4
  from 
    students as ref_0
          inner join students as ref_1
              right join students as ref_2
              on ((ref_1.student_id MOD
-- 1866000081
 ref_2.student_id) 
                  or ((ref_2.student_id >
-- 1780172261
 ref_2.student_id) 
                    or (ref_1.student_id =
-- 337453826
 ref_1.student_id)))
            right join students as ref_3
            on ((ref_2.student_id2 is NULL) 
                or (ref_1.student_id is not NULL))
          on (ref_0.student_id is NULL)
        inner join students as ref_4
          left join (select  
                57 as c0, 
                ref_5.student_id2 as c1, 
                ref_5.student_id2 as c2, 
                ref_5.student_id as c3
              from 
                students as ref_5
              where ref_5.student_id =
-- 337453826
 ref_5.student_id) as subq_0
          on (((1=1)) 
              or ((((1=1)) 
                  or (((((subq_0.c3 !=
-- 733053144
 subq_0.c3) 
                          or (ref_4.student_id LIKE
-- 1941690360
 subq_0.c3)) 
                        or (EXISTS (
                          select  
                              82 as c0, 
                              59 as c1
                            from 
                              students as ref_6
                            where ((ref_4.student_id LIKE
-- 1941690360
 ref_4.student_id) 
                                and (ref_6.student_id <>
-- 400000569
 subq_0.c3)) 
                              and (ref_4.student_id <>
-- 400000569
 ref_6.student_id)))) 
                      or (EXISTS (
                        select  
                            subq_0.c2 as c0
                          from 
                            students as ref_7
                          where ref_4.student_id <=
-- 1900553541
 ref_4.student_id))) 
                    and (subq_0.c3 <>
-- 400000569
 ref_4.student_id))) 
                or (subq_0.c3 LIKE
-- 410409117
 ref_4.student_id2)))
        on ((1<>1))
      inner join (select  
            ref_10.student_id as c0, 
            ref_10.student_id2 as c1
          from 
            students as ref_8
              inner join students as ref_9
                inner join students as ref_10
                  right join students as ref_11
                  on (ref_10.student_id >=
-- 1450956042
 ref_11.student_id)
                on ((ref_11.student_id is NULL) 
                    or (((1=1)) 
                      and (ref_9.student_id2 is NULL)))
              on (ref_10.student_id LIKE
-- 410409117
 ref_10.student_id2)
          where ref_10.student_id >
-- 1780172261
 ref_8.student_id) as subq_1
      on ((ref_3.student_id LIKE
-- 1941690360
 subq_0.c3) 
          and ((((subq_0.c2 LIKE
-- 847228023
 ref_4.student_id) 
                and ((1=1))) 
              and (subq_0.c3 MOD
-- 1866000081
 ref_0.student_id)) 
            or (subq_0.c3 is not NULL)))
  where (1<>1)), 

jennifer_1 AS (select  
    subq_2.c0 as c0, 
    (select student_id2 from students)
       as c1, 
    subq_2.c0 as c2, 
    subq_2.c1 as c3
  from 
    (select  
          ref_12.student_id2 as c0, 
          case when (EXISTS (
                select  
                    ref_13.student_id as c0, 
                    ref_12.student_id as c1, 
                    ref_12.student_id as c2, 
                    ref_13.student_id2 as c3, 
                    16 as c4, 
                    ref_12.student_id as c5, 
                    ref_12.student_id as c6
                  from 
                    students as ref_13
                  where (1<>1))) 
              and ((EXISTS (
                  select  
                      ref_14.student_id as c0, 
                      ref_14.student_id2 as c1, 
                      ref_12.student_id2 as c2, 
                      (select student_id2 from students)
                         as c3, 
                      ref_12.student_id as c4, 
                      (select student_id2 from students)
                         as c5, 
                      ref_14.student_id2 as c6, 
                      ref_12.student_id2 as c7, 
                      23 as c8, 
                      ref_12.student_id as c9, 
                      ref_14.student_id as c10, 
                      ref_14.student_id as c11
                    from 
                      students as ref_14
                    where ref_14.student_id LIKE
-- 410409117
 ref_12.student_id2)) 
                and (ref_12.student_id is NULL)) then ref_12.student_id2 else ref_12.student_id2 end
             as c1
        from 
          students as ref_12
        where (ref_12.student_id >
-- 1780172261
 ref_12.student_id) 
          and (ref_12.student_id <=
-- 1900553541
 ref_12.student_id)) as subq_2
  where (select student_id from students)
       <=
-- 1900553541
 case when case when (select student_id from students)
               MOD
-- 1866000081
 (select student_id from students)
               then subq_2.c0 else subq_2.c0 end
           is not NULL then case when ((select student_id from students)
               LIKE
-- 1941690360
 cast(null as DOUBLE)) 
          and ((((1=1)) 
              and (EXISTS (
                select  
                    ref_15.student_id as c0, 
                    subq_2.c1 as c1, 
                    ref_15.student_id2 as c2, 
                    subq_2.c1 as c3, 
                    ref_15.student_id as c4, 
                    ref_15.student_id as c5, 
                    7 as c6, 
                    subq_2.c1 as c7, 
                    subq_2.c1 as c8, 
                    subq_2.c1 as c9, 
                    ref_15.student_id2 as c10, 
                    subq_2.c0 as c11, 
                    subq_2.c1 as c12, 
                    ref_15.student_id2 as c13, 
                    ref_15.student_id2 as c14, 
                    subq_2.c0 as c15, 
                    37 as c16, 
                    ref_15.student_id2 as c17, 
                    ref_15.student_id2 as c18
                  from 
                    students as ref_15
                  where (ref_15.student_id2 is not NULL) 
                    and ((1=1))))) 
            or ((select student_id from students)
                 =
-- 337453826
 cast(null as DOUBLE))) then CONCAT
-- 887077888
(
          cast(cast(null as DOUBLE) as DOUBLE),
          cast((select student_id from students)
             as DOUBLE)) else CONCAT
-- 887077888
(
          cast(cast(null as DOUBLE) as DOUBLE),
          cast((select student_id from students)
             as DOUBLE)) end
         else case when ((select student_id from students)
               LIKE
-- 1941690360
 cast(null as DOUBLE)) 
          and ((((1=1)) 
              and (EXISTS (
                select  
                    ref_15.student_id as c0, 
                    subq_2.c1 as c1, 
                    ref_15.student_id2 as c2, 
                    subq_2.c1 as c3, 
                    ref_15.student_id as c4, 
                    ref_15.student_id as c5, 
                    7 as c6, 
                    subq_2.c1 as c7, 
                    subq_2.c1 as c8, 
                    subq_2.c1 as c9, 
                    ref_15.student_id2 as c10, 
                    subq_2.c0 as c11, 
                    subq_2.c1 as c12, 
                    ref_15.student_id2 as c13, 
                    ref_15.student_id2 as c14, 
                    subq_2.c0 as c15, 
                    37 as c16, 
                    ref_15.student_id2 as c17, 
                    ref_15.student_id2 as c18
                  from 
                    students as ref_15
                  where (ref_15.student_id2 is not NULL) 
                    and ((1=1))))) 
            or ((select student_id from students)
                 =
-- 337453826
 cast(null as DOUBLE))) then CONCAT
-- 887077888
(
          cast(cast(null as DOUBLE) as DOUBLE),
          cast((select student_id from students)
             as DOUBLE)) else CONCAT
-- 887077888
(
          cast(cast(null as DOUBLE) as DOUBLE),
          cast((select student_id from students)
             as DOUBLE)) end
         end
      ), 

jennifer_2 AS (select  
    subq_3.c2 as c0, 
    subq_3.c1 as c1, 
    subq_3.c0 as c2, 
    subq_3.c0 as c3, 
    subq_3.c1 as c4
  from 
    (select  
          ref_17.student_id as c0, 
          ref_18.student_id2 as c1, 
          ref_18.student_id2 as c2, 
          ref_16.student_id as c3
        from 
          students as ref_16
            right join students as ref_17
              left join students as ref_18
              on (ref_18.student_id2 is NULL)
            on (cast(null as DOUBLE) <>
-- 400000569
 ref_16.student_id)
        where (ref_16.student_id is NULL) 
          or (((select student_id from students)
                 >=
-- 1450956042
 ref_16.student_id) 
            or ((EXISTS (
                select  
                    ref_18.student_id2 as c0, 
                    ref_16.student_id as c1, 
                    ref_18.student_id2 as c2, 
                    ref_16.student_id2 as c3, 
                    ref_17.student_id as c4
                  from 
                    students as ref_19
                  where (select student_id from students)
                       LIKE
-- 1941690360
 ref_17.student_id)) 
              and (ref_16.student_id MOD
-- 1866000081
 ref_18.student_id)))) as subq_3
  where subq_3.c0 LIKE
-- 410409117
 subq_3.c2), 

jennifer_3 AS (select  
    subq_4.c0 as c0, 
    subq_4.c4 as c1, 
    subq_4.c3 as c2, 
    subq_4.c3 as c3, 
    subq_4.c3 as c4, 
    subq_4.c1 as c5, 
    subq_4.c1 as c6, 
    subq_4.c4 as c7, 
    subq_4.c5 as c8, 
    31 as c9
  from 
    (select  
          ref_20.student_id2 as c0, 
          ref_20.student_id as c1, 
          ref_20.student_id as c2, 
          ref_20.student_id as c3, 
          cast(coalesce(ref_20.student_id2,
            ref_20.student_id2) as TEXT) as c4, 
          ref_20.student_id as c5
        from 
          students as ref_20
        where EXISTS (
          select  
              ref_20.student_id as c0, 
              ref_21.student_id2 as c1, 
              ref_21.student_id2 as c2, 
              ref_20.student_id as c3
            from 
              students as ref_21
            where ref_20.student_id >
-- 1780172261
 ref_20.student_id)) as subq_4
  where subq_4.c5 MOD
-- 1866000081
 subq_4.c5), 

jennifer_4 AS (select  
    subq_5.c6 as c0, 
    subq_5.c6 as c1
  from 
    (select  
          ref_23.student_id2 as c0, 
          ref_22.student_id2 as c1, 
          ref_22.student_id2 as c2, 
          ref_24.student_id2 as c3, 
          (select student_id from students)
             as c4, 
          ref_22.student_id2 as c5, 
          ref_24.student_id as c6, 
          ref_24.student_id2 as c7, 
          ref_24.student_id as c8
        from 
          students as ref_22
              inner join students as ref_23
              on ((ref_22.student_id2 is not NULL) 
                  or (((1=1)) 
                    or (ref_22.student_id <>
-- 400000569
 ref_22.student_id)))
            left join students as ref_24
            on (ref_23.student_id <
-- 672655340
 cast(null as DOUBLE))
        where ref_23.student_id <>
-- 400000569
 ref_23.student_id) as subq_5
  where (subq_5.c5 is NULL) 
    or (subq_5.c8 <=
-- 1900553541
 subq_5.c6))
select  
    subq_6.c6 as c0, 
    33 as c1
  from 
    (select  
          ref_25.student_id2 as c0, 
          ref_25.student_id2 as c1, 
          ref_25.student_id as c2, 
          ref_25.student_id as c3, 
          ref_25.student_id2 as c4, 
          (select student_id2 from students)
             as c5, 
          ref_25.student_id as c6
        from 
          students as ref_25
        where ((ref_25.student_id MOD
-- 1866000081
 ref_25.student_id) 
            and ((ref_25.student_id ==
-- 1081174232
 ref_25.student_id) 
              or (ref_25.student_id >=
-- 1450956042
 ref_25.student_id))) 
          and ((1<>1))) as subq_6
  where ((select student_id from students)
         <
-- 672655340
 (select student_id from students)
        ) 
    and (EXISTS (
      select  
          ref_27.c2 as c0, 
          ref_26.student_id as c1
        from 
          students as ref_26
            right join jennifer_0 as ref_27
            on (ref_26.student_id2 is NULL)
        where ((subq_6.c3 <>
-- 400000569
 subq_6.c3) 
            and (EXISTS (
              select  
                  ref_28.c1 as c0, 
                  subq_6.c5 as c1, 
                  ref_26.student_id as c2, 
                  ref_27.c1 as c3, 
                  (select student_id from students)
                     as c4, 
                  subq_6.c1 as c5, 
                  ref_28.c1 as c6, 
                  subq_6.c3 as c7, 
                  ref_27.c3 as c8
                from 
                  jennifer_1 as ref_28
                where subq_6.c3 MOD
-- 1866000081
 ref_27.c0))) 
          and (EXISTS (
            select  
                ref_29.c0 as c0, 
                ref_26.student_id2 as c1
              from 
                jennifer_1 as ref_29
              where ref_29.c3 is not NULL))))
