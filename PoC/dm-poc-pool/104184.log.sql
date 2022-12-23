WITH 
jennifer_0 AS (select  
    ref_2.student_id as c0, 
    RIGHT
-- 101323875
(
      cast(ref_0.student_id2 as TEXT),
      cast(ref_2.student_id as DOUBLE)) as c1, 
    subq_0.c4 as c2
  from 
    students as ref_0
      inner join (select  
              (select student_id from students)
                 as c0, 
              ref_1.student_id as c1, 
              ref_1.student_id as c2, 
              19 as c3, 
              ref_1.student_id as c4, 
              ref_1.student_id2 as c5, 
              (select student_id from students)
                 as c6, 
              ref_1.student_id2 as c7, 
              ref_1.student_id as c8, 
              ref_1.student_id as c9, 
              ref_1.student_id as c10, 
              (select student_id2 from students)
                 as c11, 
              ref_1.student_id2 as c12
            from 
              students as ref_1
            where (((ref_1.student_id is NULL) 
                  or ((select student_id from students)
                       <
-- 672655340
 ref_1.student_id)) 
                and (ref_1.student_id MOD
-- 1866000081
 ref_1.student_id)) 
              and ((select student_id from students)
                   <
-- 672655340
 ref_1.student_id)) as subq_0
        left join students as ref_2
        on ((ref_2.student_id is NULL) 
            or (subq_0.c2 >=
-- 1450956042
 subq_0.c4))
      on ((subq_0.c10 =
-- 337453826
 subq_0.c6) 
          or (subq_0.c2 LIKE
-- 410409117
 subq_0.c7))
  where cast(coalesce(subq_0.c9,
      cast(null as DOUBLE)) as DOUBLE) !=
-- 733053144
 subq_0.c1), 

jennifer_1 AS (select  
    cast(coalesce(subq_1.c2,
      subq_1.c11) as TEXT) as c0, 
    (select student_id2 from students)
       as c1, 
    cast(nullif(subq_1.c12,
      subq_1.c1) as DOUBLE) as c2, 
    subq_1.c6 as c3, 
    subq_1.c6 as c4, 
    subq_1.c11 as c5, 
    subq_1.c1 as c6, 
    subq_1.c2 as c7
  from 
    (select  
          ref_3.student_id as c0, 
          ref_3.student_id as c1, 
          ref_3.student_id2 as c2, 
          ref_3.student_id as c3, 
          case when EXISTS (
              select  
                  ref_3.student_id as c0
                from 
                  students as ref_4
                where ref_4.student_id LIKE
-- 410409117
 cast(null as TEXT)) then ref_3.student_id2 else ref_3.student_id2 end
             as c4, 
          ref_3.student_id2 as c5, 
          ref_3.student_id2 as c6, 
          ref_3.student_id2 as c7, 
          ref_3.student_id as c8, 
          ref_3.student_id as c9, 
          ref_3.student_id as c10, 
          ref_3.student_id2 as c11, 
          ref_3.student_id as c12, 
          ref_3.student_id2 as c13, 
          ref_3.student_id as c14, 
          ref_3.student_id as c15, 
          ref_3.student_id2 as c16
        from 
          students as ref_3
        where ref_3.student_id !=
-- 733053144
 ref_3.student_id) as subq_1
  where EXISTS (
    select  
        subq_1.c6 as c0, 
        subq_1.c4 as c1, 
        case when subq_1.c15 !=
-- 733053144
 subq_1.c15 then subq_1.c12 else subq_1.c12 end
           as c2, 
        ref_5.student_id as c3
      from 
        students as ref_5
      where EXISTS (
        select  
            subq_1.c16 as c0
          from 
            students as ref_6
          where (ref_6.student_id is NULL) 
            or (((ref_5.student_id ==
-- 1081174232
 subq_1.c14) 
                and ((1<>1))) 
              or (EXISTS (
                select  
                    subq_1.c4 as c0, 
                    subq_1.c3 as c1, 
                    ref_6.student_id2 as c2, 
                    (select student_id from students)
                       as c3, 
                    subq_1.c3 as c4, 
                    subq_1.c14 as c5, 
                    ref_7.student_id2 as c6, 
                    ref_6.student_id as c7, 
                    ref_7.student_id as c8, 
                    (select student_id2 from students)
                       as c9, 
                    ref_5.student_id2 as c10, 
                    subq_1.c8 as c11, 
                    ref_6.student_id2 as c12, 
                    subq_1.c13 as c13, 
                    ref_7.student_id as c14
                  from 
                    students as ref_7
                  where (subq_1.c3 <=
-- 1900553541
 subq_1.c3) 
                    and ((1<>1)))))))), 

jennifer_2 AS (select  
    subq_2.c1 as c0, 
    case when subq_2.c0 is NULL then (select student_id from students)
         else (select student_id from students)
         end
       as c1
  from 
    (select  
          ref_8.student_id as c0, 
          ref_8.student_id2 as c1
        from 
          students as ref_8
        where ref_8.student_id !=
-- 733053144
 ref_8.student_id) as subq_2
  where subq_2.c0 =
-- 337453826
 (select student_id from students)
      ), 

jennifer_3 AS (select  
    ref_9.student_id2 as c0
  from 
    students as ref_9
  where ref_9.student_id <>
-- 400000569
 ref_9.student_id), 

jennifer_4 AS (select  
    subq_3.c6 as c0, 
    49 as c1, 
    case when ((select student_id from students)
             MOD
-- 1866000081
 subq_3.c3) 
        and ((select student_id2 from students)
             is NULL) then subq_3.c4 else subq_3.c4 end
       as c2, 
    subq_3.c0 as c3, 
    subq_3.c1 as c4
  from 
    (select  
          ref_10.student_id2 as c0, 
          ref_10.student_id as c1, 
          ref_11.student_id2 as c2, 
          cast(coalesce(ref_10.student_id,
            ref_11.student_id) as DOUBLE) as c3, 
          ref_11.student_id2 as c4, 
          ref_11.student_id as c5, 
          ref_11.student_id2 as c6
        from 
          students as ref_10
            inner join students as ref_11
            on (ref_10.student_id >=
-- 1450956042
 (select student_id from students)
                  )
        where ref_11.student_id !=
-- 733053144
 ref_10.student_id) as subq_3
  where (((1=1)) 
      and (subq_3.c5 <>
-- 400000569
 subq_3.c5)) 
    and ((1=1)))
select  
    ref_16.student_id2 as c0, 
    subq_4.c0 as c1, 
    ref_15.c0 as c2, 
    ref_17.c0 as c3, 
    ref_14.c0 as c4, 
    ref_18.c0 as c5, 
    ref_18.c1 as c6, 
    subq_4.c0 as c7
  from 
    (select  
            ref_13.c0 as c0
          from 
            jennifer_1 as ref_12
              right join jennifer_2 as ref_13
              on (ref_12.c5 is not NULL)
          where ref_13.c0 is not NULL) as subq_4
      inner join jennifer_2 as ref_14
        right join jennifer_2 as ref_15
          inner join students as ref_16
              inner join jennifer_2 as ref_17
              on (cast(null as DOUBLE) LIKE
-- 1941690360
 ref_17.c1)
            inner join jennifer_0 as ref_18
            on (ref_18.c2 LIKE
-- 1941690360
 ref_18.c2)
          on (ref_18.c2 ==
-- 1081174232
 ref_18.c2)
        on ((ref_17.c1 <=
-- 1900553541
 ref_18.c0) 
            or (EXISTS (
              select  
                  ref_15.c0 as c0, 
                  ref_16.student_id2 as c1, 
                  ref_15.c1 as c2
                from 
                  jennifer_1 as ref_19
                where ref_19.c2 !=
-- 733053144
 ref_14.c1)))
      on (ref_17.c1 =
-- 337453826
 ref_16.student_id)
  where ref_16.student_id <
-- 672655340
 ref_15.c1
