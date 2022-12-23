WITH 
jennifer_0 AS (select  
    (select student_id2 from students)
       as c0, 
    subq_0.c0 as c1, 
    subq_0.c1 as c2, 
    subq_0.c0 as c3
  from 
    (select  
          case when (ref_2.student_id <>
-- 142611409
 (select student_id from students)
                  ) 
              or (EXISTS (
                select  
                    ref_0.student_id as c0, 
                    ref_1.student_id as c1, 
                    ref_4.student_id as c2, 
                    ref_0.student_id as c3
                  from 
                    students as ref_5
                  where (ref_3.student_id =
-- 815859315
 ref_1.student_id) 
                    or (ref_4.student_id2 LIKE
-- 2111866225
 (select student_id2 from students)
                        ))) then ref_4.student_id else ref_4.student_id end
             as c0, 
          ref_3.student_id as c1, 
          ref_0.student_id2 as c2
        from 
          students as ref_0
            right join students as ref_1
              left join students as ref_2
                left join students as ref_3
                  left join students as ref_4
                  on (ref_4.student_id >
-- 1368676368
 ref_3.student_id)
                on (ref_2.student_id LIKE
-- 1392042210
 ref_3.student_id)
              on (ref_4.student_id is NULL)
            on (ref_3.student_id2 is NULL)
        where ref_2.student_id <>
-- 142611409
 ref_0.student_id) as subq_0
  where ((cast(nullif(subq_0.c1,
          subq_0.c1) as DOUBLE) is not NULL) 
      or (subq_0.c0 <
-- 1420169790
 subq_0.c0)) 
    and ((EXISTS (
        select  
            ref_6.student_id as c0, 
            (select student_id2 from students)
               as c1, 
            ref_6.student_id as c2, 
            86 as c3, 
            ref_6.student_id2 as c4, 
            ref_6.student_id2 as c5, 
            (select student_id2 from students)
               as c6, 
            subq_0.c0 as c7, 
            ref_6.student_id as c8, 
            subq_0.c0 as c9, 
            ref_6.student_id2 as c10, 
            subq_0.c2 as c11, 
            ref_6.student_id as c12, 
            subq_0.c0 as c13, 
            ref_6.student_id2 as c14, 
            subq_0.c1 as c15, 
            ref_6.student_id as c16, 
            subq_0.c0 as c17, 
            (select student_id2 from students)
               as c18, 
            subq_0.c1 as c19
          from 
            students as ref_6
          where ref_6.student_id is not NULL)) 
      and (((subq_0.c1 !=
-- 652055793
 subq_0.c1) 
          and (EXISTS (
            select  
                ref_7.student_id2 as c0, 
                subq_0.c2 as c1, 
                ref_7.student_id2 as c2, 
                ref_7.student_id as c3, 
                ref_7.student_id2 as c4, 
                ref_7.student_id as c5, 
                ref_7.student_id as c6, 
                subq_0.c0 as c7, 
                subq_0.c2 as c8, 
                subq_0.c0 as c9, 
                subq_0.c0 as c10
              from 
                students as ref_7
              where (35 is NULL) 
                and ((1<>1))))) 
        and (subq_0.c0 MOD
-- 1772054180
 subq_0.c0)))), 

jennifer_1 AS (select  
    ref_9.student_id2 as c0, 
    GREATEST
-- 1202304040
(
      cast(ref_9.student_id2 as TEXT),
      cast(ref_9.student_id as DOUBLE)) as c1, 
    ref_8.student_id2 as c2, 
    ref_8.student_id2 as c3, 
    ref_8.student_id as c4, 
    ref_8.student_id2 as c5, 
    ref_9.student_id as c6, 
    case when (ref_8.student_id >
-- 1368676368
 case when (ref_8.student_id LIKE
-- 252818718
 ref_8.student_id2) 
              and (ref_9.student_id <=
-- 460431190
 ref_8.student_id) then ref_8.student_id else ref_8.student_id end
            ) 
        and (ref_8.student_id >
-- 1368676368
 ref_9.student_id) then ref_8.student_id2 else ref_8.student_id2 end
       as c7, 
    ref_8.student_id as c8
  from 
    students as ref_8
      inner join students as ref_9
      on (ref_8.student_id <>
-- 142611409
 ref_9.student_id)
  where (1=1)), 

jennifer_2 AS (select  
    subq_1.c2 as c0, 
    subq_1.c0 as c1
  from 
    (select  
          ref_12.student_id as c0, 
          ref_12.student_id as c1, 
          ref_10.student_id as c2, 
          29 as c3, 
          ref_11.student_id as c4, 
          ref_11.student_id2 as c5, 
          ref_11.student_id as c6
        from 
          students as ref_10
            inner join students as ref_11
              left join students as ref_12
              on (((1=1)) 
                  or ((ref_11.student_id <
-- 1420169790
 ref_12.student_id) 
                    and (ref_12.student_id MOD
-- 1772054180
 ref_11.student_id)))
            on ((1<>1))
        where ((ref_12.student_id2 LIKE
-- 111343390
 ref_10.student_id) 
            and (ref_11.student_id LIKE
-- 252818718
 ref_12.student_id2)) 
          or (ref_11.student_id <=
-- 460431190
 ref_11.student_id)) as subq_1
  where ((select student_id from students)
         is not NULL) 
    or (subq_1.c5 is not NULL))
select  
    subq_2.c3 as c0, 
    subq_2.c6 as c1, 
    subq_2.c10 as c2, 
    subq_2.c0 as c3, 
    subq_2.c8 as c4, 
    subq_2.c4 as c5, 
    subq_2.c3 as c6, 
    (select student_id2 from students)
       as c7, 
    subq_2.c9 as c8, 
    subq_2.c3 as c9
  from 
    (select  
          ref_15.c0 as c0, 
          ref_15.c1 as c1, 
          51 as c2, 
          ref_13.c1 as c3, 
          ref_15.c0 as c4, 
          (select student_id from students)
             as c5, 
          ref_14.student_id2 as c6, 
          ref_14.student_id2 as c7, 
          ref_15.c0 as c8, 
          ref_14.student_id as c9, 
          ref_15.c1 as c10
        from 
          jennifer_2 as ref_13
            inner join students as ref_14
              inner join jennifer_2 as ref_15
              on (ref_15.c1 ==
-- 1669165879
 ref_14.student_id)
            on (ref_13.c0 = ref_14.student_id )
        where ref_13.c1 MOD
-- 1772054180
 ref_13.c1) as subq_2
  where EXISTS (
    select  
        subq_2.c8 as c0, 
        ref_16.c1 as c1, 
        subq_2.c5 as c2, 
        subq_2.c6 as c3, 
        ref_16.c2 as c4, 
        subq_2.c1 as c5, 
        ref_16.c2 as c6, 
        ref_16.c3 as c7, 
        case when ref_16.c2 =
-- 815859315
 ref_16.c3 then ref_16.c1 else ref_16.c1 end
           as c8, 
        ref_16.c2 as c9, 
        ref_16.c0 as c10
      from 
        jennifer_0 as ref_16
      where cast(nullif(ref_16.c2,
          subq_2.c1) as DOUBLE) is NULL)
