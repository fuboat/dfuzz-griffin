WITH 
jennifer_0 AS (select  
    ref_3.student_id as c0, 
    cast(nullif(ref_0.student_id,
      subq_0.c2) as DOUBLE) as c1, 
    ref_2.student_id2 as c2, 
    COALESCE
-- 104152274
(
      cast(case when ref_4.student_id LIKE
-- 1941690360
 ref_8.student_id then ref_7.student_id else ref_7.student_id end
         as DOUBLE),
      cast(ref_5.student_id as DOUBLE)) as c3, 
    ref_3.student_id as c4
  from 
    students as ref_0
        inner join students as ref_1
                inner join students as ref_2
                on (ref_2.student_id is NULL)
              inner join students as ref_3
              on ((cast(null as DOUBLE) !=
-- 733053144
 ref_2.student_id) 
                  and (ref_2.student_id <
-- 672655340
 ref_3.student_id))
            inner join students as ref_4
                left join students as ref_5
                on (EXISTS (
                    select  
                        ref_6.student_id as c0, 
                        38 as c1
                      from 
                        students as ref_6
                      where (1=1)))
              inner join students as ref_7
              on (ref_5.student_id is NULL)
            on ((ref_7.student_id2 LIKE
-- 847228023
 ref_3.student_id) 
                and (ref_3.student_id2 is NULL))
          inner join students as ref_8
          on ((select student_id2 from students)
                 LIKE
-- 847228023
 ref_8.student_id)
        on (67 is not NULL)
      right join (select  
            ref_10.student_id2 as c0, 
            ref_11.student_id2 as c1, 
            ref_11.student_id as c2, 
            ref_10.student_id2 as c3
          from 
            students as ref_9
              inner join students as ref_10
                left join students as ref_11
                on (ref_10.student_id2 LIKE
-- 847228023
 cast(null as DOUBLE))
              on (ref_9.student_id ==
-- 1081174232
 ref_10.student_id)
          where (ref_11.student_id !=
-- 733053144
 ref_9.student_id) 
            and (ref_9.student_id MOD
-- 1866000081
 ref_9.student_id)) as subq_0
      on (ref_3.student_id2 is not NULL)
  where ref_1.student_id <>
-- 400000569
 cast(coalesce(ref_4.student_id,
      ref_5.student_id) as DOUBLE)), 

jennifer_1 AS (select  
    subq_1.c0 as c0, 
    subq_1.c0 as c1
  from 
    (select  
          ref_12.student_id as c0, 
          ref_12.student_id as c1
        from 
          students as ref_12
        where (ref_12.student_id LIKE
-- 1941690360
 ref_12.student_id) 
          or (ref_12.student_id >=
-- 1450956042
 ref_12.student_id)) as subq_1
  where EXISTS (
    select  
        subq_2.c2 as c0, 
        subq_2.c3 as c1, 
        subq_2.c0 as c2, 
        subq_1.c0 as c3, 
        subq_2.c2 as c4, 
        ref_13.student_id2 as c5
      from 
        students as ref_13
          inner join (select  
                ref_14.student_id2 as c0, 
                ref_14.student_id2 as c1, 
                ref_14.student_id2 as c2, 
                ref_14.student_id as c3
              from 
                students as ref_14
              where subq_1.c1 LIKE
-- 410409117
 ref_14.student_id2) as subq_2
          on ((1<>1))
      where case when EXISTS (
            select  
                ref_15.student_id as c0, 
                ref_15.student_id as c1, 
                ref_13.student_id as c2, 
                ref_13.student_id2 as c3, 
                subq_2.c0 as c4, 
                ref_15.student_id2 as c5, 
                subq_2.c3 as c6, 
                ref_15.student_id2 as c7, 
                (select student_id from students)
                   as c8, 
                subq_1.c0 as c9, 
                subq_2.c0 as c10, 
                subq_2.c3 as c11, 
                subq_2.c3 as c12
              from 
                students as ref_15
              where ref_13.student_id !=
-- 733053144
 subq_1.c1) then subq_2.c3 else subq_2.c3 end
           !=
-- 733053144
 subq_1.c0)), 

jennifer_2 AS (select  
    subq_3.c11 as c0, 
    subq_3.c10 as c1, 
    subq_3.c11 as c2, 
    subq_3.c6 as c3, 
    16 as c4, 
    (select student_id from students)
       as c5, 
    subq_3.c1 as c6
  from 
    (select  
          ref_16.student_id as c0, 
          ref_16.student_id2 as c1, 
          ref_16.student_id2 as c2, 
          ref_16.student_id2 as c3, 
          ref_16.student_id2 as c4, 
          ref_16.student_id2 as c5, 
          case when (((ref_16.student_id is NULL) 
                  and ((1=1))) 
                or (ref_16.student_id =
-- 337453826
 ref_16.student_id)) 
              or ((((ref_16.student_id >=
-- 1450956042
 ref_16.student_id) 
                    or ((ref_16.student_id <=
-- 1900553541
 ref_16.student_id) 
                      and (EXISTS (
                        select  
                            ref_17.student_id as c0
                          from 
                            students as ref_17
                          where ref_17.student_id2 LIKE
-- 1516266761
 ref_17.student_id2)))) 
                  or (ref_16.student_id !=
-- 733053144
 ref_16.student_id)) 
                or ((1<>1))) then ref_16.student_id else ref_16.student_id end
             as c6, 
          ref_16.student_id as c7, 
          ref_16.student_id as c8, 
          ref_16.student_id2 as c9, 
          ref_16.student_id2 as c10, 
          ref_16.student_id2 as c11
        from 
          students as ref_16
        where (1<>1)) as subq_3
  where (((subq_3.c0 <>
-- 400000569
 subq_3.c7) 
        and (cast(null as DOUBLE) <>
-- 400000569
 subq_3.c0)) 
      or (cast(nullif(subq_3.c6,
          subq_3.c8) as DOUBLE) >=
-- 1450956042
 subq_3.c6)) 
    or (subq_3.c7 <=
-- 1900553541
 subq_3.c6)), 

jennifer_3 AS (select  
    subq_4.c0 as c0, 
    EXP
-- 1943003493
(
      cast(subq_5.c0 as DOUBLE)) as c1, 
    subq_5.c0 as c2, 
    ref_20.student_id as c3, 
    63 as c4
  from 
    (select  
            ref_18.student_id2 as c0
          from 
            students as ref_18
          where (select student_id from students)
               <
-- 672655340
 ref_18.student_id) as subq_4
      right join (select  
              ref_19.student_id as c0
            from 
              students as ref_19
            where ref_19.student_id >=
-- 1450956042
 ref_19.student_id) as subq_5
        inner join students as ref_20
        on (subq_5.c0 = ref_20.student_id )
      on (ref_20.student_id !=
-- 733053144
 subq_5.c0)
  where (ref_20.student_id2 LIKE
-- 847228023
 (select student_id from students)
        ) 
    and (ref_20.student_id !=
-- 733053144
 ref_20.student_id))
select  
    subq_6.c0 as c0, 
    subq_6.c1 as c1
  from 
    (select  
          ref_23.c3 as c0, 
          ref_21.c1 as c1
        from 
          jennifer_1 as ref_21
              inner join students as ref_22
              on ((1=1))
            right join jennifer_2 as ref_23
            on (ref_21.c1 <=
-- 1900553541
 ref_23.c3)
        where ref_23.c5 <=
-- 1900553541
 ref_23.c3) as subq_6
  where subq_6.c1 !=
-- 733053144
 GREATEST
-- 1291554098
(
      cast((select student_id2 from students)
         as TEXT),
      cast(subq_6.c0 as DOUBLE))
