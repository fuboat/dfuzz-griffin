WITH 
jennifer_0 AS (select  
    ref_0.student_id as c0, 
    case when ref_0.student_id <
-- 1807717081
 ref_0.student_id then 65 else 65 end
       as c1, 
    46 as c2, 
    ref_0.student_id2 as c3, 
    67 as c4, 
    ref_0.student_id as c5, 
    ref_0.student_id2 as c6, 
    ref_0.student_id2 as c7
  from 
    students as ref_0
  where ref_0.student_id2 is NULL), 

jennifer_1 AS (select  
    cast(coalesce((select student_id from students)
        ,
      cast(coalesce(ref_1.student_id,
        ref_1.student_id) as DOUBLE)) as DOUBLE) as c0, 
    ref_1.student_id as c1
  from 
    students as ref_1
  where ref_1.student_id MOD
-- 475697057
 ref_1.student_id), 

jennifer_2 AS (select  
    subq_0.c0 as c0, 
    case when EXISTS (
        select  
            subq_0.c2 as c0, 
            ref_4.student_id2 as c1
          from 
            students as ref_4
          where ((1=1)) 
            or ((1<>1))) then subq_0.c3 else subq_0.c3 end
       as c1, 
    case when subq_0.c2 =
-- 233706126
 subq_0.c2 then subq_0.c0 else subq_0.c0 end
       as c2, 
    subq_0.c0 as c3, 
    subq_0.c0 as c4, 
    subq_0.c0 as c5, 
    subq_0.c1 as c6, 
    subq_0.c1 as c7, 
    3 as c8
  from 
    (select  
          ref_2.student_id2 as c0, 
          ref_2.student_id as c1, 
          ref_2.student_id as c2, 
          ref_2.student_id2 as c3
        from 
          students as ref_2
        where EXISTS (
          select  
              ref_2.student_id as c0, 
              ref_2.student_id as c1, 
              ref_3.student_id as c2, 
              ref_2.student_id as c3, 
              ref_3.student_id2 as c4, 
              (select student_id from students)
                 as c5, 
              ref_2.student_id as c6
            from 
              students as ref_3
            where ref_3.student_id !=
-- 1189223059
 ref_2.student_id)) as subq_0
  where subq_0.c1 LIKE
-- 556621710
 subq_0.c3), 

jennifer_3 AS (select  
    subq_1.c1 as c0, 
    subq_1.c1 as c1
  from 
    (select  
          case when EXISTS (
              select  
                  ref_5.student_id2 as c0, 
                  ref_6.student_id2 as c1, 
                  ref_6.student_id2 as c2
                from 
                  students as ref_6
                where ref_6.student_id LIKE
-- 556621710
 ref_6.student_id2) then (select student_id from students)
               else (select student_id from students)
               end
             as c0, 
          ref_5.student_id as c1
        from 
          students as ref_5
        where ref_5.student_id2 is not NULL) as subq_1
  where ((subq_1.c1 >=
-- 211118475
 subq_1.c1) 
      and ((subq_1.c1 <
-- 1807717081
 subq_1.c0) 
        or (subq_1.c0 =
-- 233706126
 subq_1.c1))) 
    or ((CHAR
-- 418878187
(
          cast(subq_1.c1 as DOUBLE)) <
-- 1807717081
 subq_1.c1) 
      and ((subq_1.c0 !=
-- 1189223059
 subq_1.c0) 
        or (subq_1.c0 <=
-- 487602186
 subq_1.c0)))), 

jennifer_4 AS (select  
    subq_2.c3 as c0, 
    case when subq_2.c13 <=
-- 487602186
 subq_2.c7 then subq_2.c2 else subq_2.c2 end
       as c1, 
    subq_2.c13 as c2, 
    subq_2.c13 as c3, 
    subq_2.c7 as c4, 
    subq_2.c13 as c5
  from 
    (select  
          ref_8.student_id as c0, 
          ref_8.student_id as c1, 
          75 as c2, 
          ref_8.student_id as c3, 
          ref_8.student_id2 as c4, 
          ref_7.student_id2 as c5, 
          ref_7.student_id2 as c6, 
          ref_7.student_id as c7, 
          ref_8.student_id2 as c8, 
          ref_7.student_id as c9, 
          ref_8.student_id as c10, 
          ref_7.student_id as c11, 
          ref_7.student_id2 as c12, 
          ref_8.student_id as c13, 
          ref_7.student_id2 as c14, 
          ref_7.student_id as c15, 
          ref_7.student_id2 as c16
        from 
          students as ref_7
            inner join students as ref_8
            on (ref_7.student_id = ref_8.student_id )
        where (ref_7.student_id2 is not NULL) 
          or (ref_7.student_id MOD
-- 475697057
 ref_8.student_id)) as subq_2
  where subq_2.c15 LIKE
-- 1786266877
 subq_2.c7), 

jennifer_5 AS (select  
    subq_3.c1 as c0, 
    subq_3.c4 as c1, 
    subq_3.c6 as c2, 
    subq_3.c3 as c3, 
    subq_3.c2 as c4, 
    subq_3.c6 as c5, 
    subq_3.c0 as c6, 
    subq_3.c4 as c7
  from 
    (select  
          ref_10.student_id as c0, 
          ref_9.student_id2 as c1, 
          ref_9.student_id2 as c2, 
          ref_9.student_id as c3, 
          ref_9.student_id2 as c4, 
          case when ((ref_9.student_id LIKE
-- 556621710
 ref_10.student_id2) 
                and ((ref_10.student_id <
-- 1807717081
 ref_10.student_id) 
                  or (ref_10.student_id <
-- 1807717081
 ref_9.student_id))) 
              and (ref_9.student_id LIKE
-- 556621710
 ref_9.student_id2) then ref_9.student_id else ref_9.student_id end
             as c5, 
          ref_10.student_id as c6, 
          ref_10.student_id as c7
        from 
          students as ref_9
            right join students as ref_10
            on ((1<>1))
        where ref_9.student_id <>
-- 1988699027
 (select student_id from students)
            ) as subq_3
  where ((1=1)) 
    and (50 is not NULL))
select  
    ref_17.student_id2 as c0, 
    ref_11.c0 as c1, 
    ref_15.student_id2 as c2, 
    ref_15.student_id as c3, 
    ref_13.c1 as c4, 
    ref_17.student_id as c5
  from 
    jennifer_3 as ref_11
        inner join jennifer_0 as ref_12
        on ((ref_12.c5 >=
-- 211118475
 ref_11.c1) 
            or (ref_11.c0 is not NULL))
      inner join jennifer_3 as ref_13
        right join jennifer_5 as ref_14
          inner join students as ref_15
              inner join students as ref_16
              on (((ref_16.student_id2 LIKE
-- 1873193468
 ref_16.student_id2) 
                    and ((1<>1))) 
                  and ((79 is not NULL) 
                    and ((ref_16.student_id MOD
-- 475697057
 ref_15.student_id) 
                      and (ref_16.student_id >
-- 90564922
 ref_15.student_id))))
            right join students as ref_17
            on (ref_16.student_id LIKE
-- 556621710
 ref_17.student_id2)
          on (ref_16.student_id is not NULL)
        on (ref_14.c6 =
-- 233706126
 ref_14.c2)
      on ((1<>1))
  where (ref_17.student_id2 is NULL) 
    and ((((1=1)) 
        and (ref_15.student_id ==
-- 533593589
 ref_11.c1)) 
      and ((1=1)))
