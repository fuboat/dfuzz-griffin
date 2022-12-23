WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0, 
    subq_0.c7 as c1, 
    subq_0.c9 as c2, 
    case when subq_0.c4 >
-- 333394793
 subq_0.c0 then subq_0.c4 else subq_0.c4 end
       as c3, 
    11 as c4, 
    cast(coalesce(subq_0.c0,
      cast(nullif(subq_0.c11,
        subq_0.c4) as DOUBLE)) as DOUBLE) as c5
  from 
    (select  
          ref_0.student_id as c0, 
          ref_0.student_id2 as c1, 
          (select student_id2 from students)
             as c2, 
          ref_0.student_id as c3, 
          case when EXISTS (
              select  
                  ref_1.student_id as c0
                from 
                  students as ref_1
                where ref_0.student_id >
-- 333394793
 ref_1.student_id) then ref_0.student_id else ref_0.student_id end
             as c4, 
          ref_0.student_id2 as c5, 
          69 as c6, 
          ref_0.student_id2 as c7, 
          ref_0.student_id as c8, 
          ref_0.student_id2 as c9, 
          ref_0.student_id2 as c10, 
          case when (EXISTS (
                select  
                    (select student_id from students)
                       as c0, 
                    ref_2.student_id as c1
                  from 
                    students as ref_2
                  where (ref_0.student_id2 LIKE
-- 900347851
 ref_2.student_id2) 
                    or ((ref_2.student_id <=
-- 1358072012
 ref_0.student_id) 
                      or (ref_2.student_id2 LIKE
-- 900347851
 (select student_id2 from students)
                          )))) 
              or ((1<>1)) then ref_0.student_id else ref_0.student_id end
             as c11, 
          ref_0.student_id as c12, 
          ref_0.student_id2 as c13
        from 
          students as ref_0
        where (ref_0.student_id <=
-- 1358072012
 ref_0.student_id) 
          or (ref_0.student_id MOD
-- 499414756
 ref_0.student_id)) as subq_0
  where subq_0.c12 <>
-- 1211649477
 cast(coalesce(case when EXISTS (
          select  
              ref_3.student_id as c0, 
              (select student_id from students)
                 as c1, 
              subq_0.c11 as c2
            from 
              students as ref_3
            where (subq_0.c12 !=
-- 2003632499
 subq_0.c11) 
              and (subq_0.c8 MOD
-- 499414756
 subq_0.c11)) then subq_0.c8 else subq_0.c8 end
        ,
      subq_0.c12) as DOUBLE)), 

jennifer_1 AS (select  
    90 as c0, 
    ref_4.student_id as c1, 
    ref_4.student_id as c2, 
    ref_4.student_id as c3, 
    ref_4.student_id as c4, 
    ref_4.student_id as c5
  from 
    students as ref_4
  where (ref_4.student_id <
-- 222534640
 ref_4.student_id) 
    or (ref_4.student_id is not NULL))
select  
    ref_12.c1 as c0, 
    ref_12.c0 as c1, 
    ref_5.c5 as c2, 
    ref_13.c0 as c3, 
    ref_9.student_id2 as c4, 
    ref_5.c4 as c5, 
    ref_5.c0 as c6
  from 
    jennifer_0 as ref_5
      left join students as ref_6
              inner join students as ref_7
                left join students as ref_8
                on (ref_7.student_id is NULL)
              on (ref_6.student_id2 is not NULL)
            inner join students as ref_9
                left join students as ref_10
                on (ref_10.student_id LIKE
-- 789348162
 (select student_id from students)
                      )
              inner join jennifer_0 as ref_11
              on (ref_9.student_id = ref_11.c3 )
            on (ref_6.student_id = ref_9.student_id )
          inner join jennifer_1 as ref_12
          on (ref_7.student_id = ref_12.c1 )
        right join jennifer_0 as ref_13
          inner join jennifer_0 as ref_14
            left join jennifer_1 as ref_15
              inner join jennifer_0 as ref_16
              on (((select student_id from students)
                       >
-- 333394793
 ref_16.c5) 
                  or ((ref_15.c5 <>
-- 1211649477
 (select student_id from students)
                        ) 
                    and (ref_15.c3 >=
-- 982200918
 ref_15.c3)))
            on (ref_15.c0 is NULL)
          on (ref_15.c3 <=
-- 1358072012
 (select student_id from students)
                )
        on (EXISTS (
            select  
                ref_16.c2 as c0, 
                ref_12.c0 as c1, 
                ref_7.student_id as c2, 
                ref_10.student_id as c3, 
                ref_14.c4 as c4, 
                ref_8.student_id as c5, 
                ref_17.student_id as c6
              from 
                students as ref_17
              where ref_10.student_id is not NULL))
      on ((1<>1))
  where (ref_9.student_id <=
-- 1358072012
 ref_11.c5) 
    and (ref_7.student_id >=
-- 982200918
 ref_11.c5)
