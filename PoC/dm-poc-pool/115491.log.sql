WITH 
jennifer_0 AS (select  
    case when subq_0.c0 >=
-- 670752506
 subq_0.c0 then subq_0.c0 else subq_0.c0 end
       as c0, 
    subq_0.c0 as c1, 
    (select student_id from students)
       as c2, 
    SIN
-- 332238283
(
      cast(subq_0.c0 as DOUBLE)) as c3, 
    subq_0.c0 as c4, 
    subq_0.c0 as c5, 
    subq_0.c0 as c6, 
    subq_0.c0 as c7, 
    subq_0.c0 as c8, 
    subq_0.c0 as c9
  from 
    (select  
          case when EXISTS (
              select  
                  ref_1.student_id as c0
                from 
                  students as ref_2
                where ref_0.student_id LIKE
-- 2025554010
 ref_0.student_id) then ref_0.student_id else ref_0.student_id end
             as c0
        from 
          students as ref_0
            right join students as ref_1
            on ((1<>1))
        where ref_1.student_id <>
-- 1250801052
 ref_0.student_id) as subq_0
  where cast(nullif(subq_0.c0,
      subq_0.c0) as DOUBLE) <
-- 245798898
 cast(coalesce(subq_0.c0,
      subq_0.c0) as DOUBLE)), 

jennifer_1 AS (select  
    ref_5.student_id as c0, 
    ref_5.student_id as c1, 
    subq_1.c9 as c2
  from 
    students as ref_3
        inner join students as ref_4
          left join students as ref_5
          on (ref_4.student_id = ref_5.student_id )
        on (ref_3.student_id = ref_5.student_id )
      right join (select  
            ref_6.student_id as c0, 
            ref_6.student_id as c1, 
            ref_7.student_id as c2, 
            ref_7.student_id as c3, 
            ref_7.student_id as c4, 
            ref_7.student_id as c5, 
            ref_6.student_id as c6, 
            ref_6.student_id as c7, 
            ref_7.student_id as c8, 
            ref_6.student_id as c9, 
            ref_6.student_id as c10, 
            87 as c11, 
            ref_7.student_id as c12, 
            ref_6.student_id as c13, 
            (select student_id from students)
               as c14, 
            ref_7.student_id as c15, 
            ref_7.student_id as c16, 
            12 as c17, 
            ref_6.student_id as c18, 
            ref_7.student_id as c19
          from 
            students as ref_6
              inner join students as ref_7
              on (ref_6.student_id >=
-- 670752506
 ref_7.student_id)
          where (ref_7.student_id <>
-- 1250801052
 ref_7.student_id) 
            or (ref_6.student_id >
-- 1135771559
 ref_7.student_id)) as subq_1
      on (ref_5.student_id <>
-- 1250801052
 subq_1.c3)
  where (subq_1.c10 <=
-- 1891252715
 subq_1.c5) 
    and (case when (1<>1) then subq_1.c3 else subq_1.c3 end
         ==
-- 1435218189
 subq_1.c15))
select  
    ref_11.c8 as c0, 
    subq_2.c0 as c1
  from 
    (select  
              ref_9.student_id as c0
            from 
              jennifer_1 as ref_8
                  inner join students as ref_9
                  on (ref_8.c2 = ref_9.student_id )
                inner join students as ref_10
                on (ref_8.c0 !=
-- 174515334
 ref_8.c1)
            where ref_10.student_id is not NULL) as subq_2
        right join jennifer_0 as ref_11
            right join students as ref_12
            on (ref_11.c1 = ref_12.student_id )
          right join jennifer_1 as ref_13
          on (ref_11.c9 = ref_13.c0 )
        on ((((1<>1)) 
              or (EXISTS (
                select  
                    ref_13.c0 as c0, 
                    ref_14.c6 as c1, 
                    subq_2.c0 as c2, 
                    ref_14.c2 as c3
                  from 
                    jennifer_0 as ref_14
                  where ((1<>1)) 
                    and ((select student_id from students)
                         is NULL)))) 
            or ((select student_id from students)
                 <>
-- 1250801052
 ref_12.student_id))
      inner join students as ref_15
      on (ref_13.c2 is not NULL)
  where ref_11.c8 !=
-- 174515334
 subq_2.c0
