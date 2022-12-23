WITH 
jennifer_0 AS (select  
    subq_0.c2 as c0, 
    subq_0.c4 as c1, 
    subq_0.c3 as c2, 
    subq_0.c2 as c3, 
    subq_0.c1 as c4, 
    subq_0.c4 as c5
  from 
    (select  
          case when EXISTS (
              select  
                  33 as c0, 
                  ref_1.student_id2 as c1
                from 
                  students as ref_1
                where (ref_1.student_id >=
-- 1184154882
 ref_1.student_id) 
                  or (ref_0.student_id2 LIKE
-- 629116052
 ref_0.student_id2)) then ref_0.student_id else ref_0.student_id end
             as c0, 
          ref_0.student_id as c1, 
          ref_0.student_id as c2, 
          ref_0.student_id2 as c3, 
          ref_0.student_id2 as c4, 
          86 as c5, 
          ref_0.student_id2 as c6, 
          ref_0.student_id as c7, 
          ref_0.student_id2 as c8
        from 
          students as ref_0
        where ref_0.student_id2 is not NULL) as subq_0
  where (EXISTS (
      select  
          subq_0.c3 as c0, 
          subq_0.c0 as c1, 
          ref_2.student_id as c2, 
          ref_2.student_id as c3, 
          ref_2.student_id2 as c4
        from 
          students as ref_2
        where subq_0.c2 MOD
-- 1544928980
 subq_0.c0)) 
    and (EXISTS (
      select  
          ref_3.student_id as c0, 
          subq_0.c3 as c1, 
          subq_0.c0 as c2, 
          ref_3.student_id2 as c3
        from 
          students as ref_3
        where ref_3.student_id >=
-- 1184154882
 (select student_id from students)
            ))), 

jennifer_1 AS (select  
    ref_4.student_id as c0, 
    ref_4.student_id2 as c1, 
    ref_4.student_id2 as c2
  from 
    students as ref_4
  where ((CHARACTER_LENGTH
-- 1053073625
(
          cast(ref_4.student_id as DOUBLE)) is NULL) 
      or (ref_4.student_id !=
-- 2026820799
 ref_4.student_id)) 
    and (ref_4.student_id2 LIKE
-- 629116052
 ref_4.student_id2)), 

jennifer_2 AS (select  
    ref_8.student_id2 as c0, 
    ref_5.student_id2 as c1, 
    (select student_id2 from students)
       as c2, 
    ref_9.student_id as c3, 
    ref_9.student_id2 as c4, 
    (select student_id2 from students)
       as c5, 
    case when (ref_6.student_id <=
-- 371752385
 ref_9.student_id) 
        or (((ref_5.student_id >=
-- 1184154882
 ref_6.student_id) 
            and (ref_9.student_id2 is NULL)) 
          and ((ref_5.student_id !=
-- 2026820799
 (select student_id from students)
                ) 
            or (ref_8.student_id <>
-- 1129643180
 cast(null as DOUBLE)))) then ref_8.student_id else ref_8.student_id end
       as c6
  from 
    students as ref_5
          inner join students as ref_6
          on (ref_5.student_id LIKE
-- 1159009628
 ref_6.student_id)
        inner join students as ref_7
        on ((1<>1))
      left join students as ref_8
        left join students as ref_9
        on (ref_9.student_id >=
-- 1184154882
 ref_8.student_id)
      on (ref_7.student_id2 LIKE
-- 629116052
 ref_9.student_id2)
  where ref_9.student_id LIKE
-- 1159009628
 ref_9.student_id), 

jennifer_3 AS (select  
    ref_10.student_id2 as c0, 
    ref_10.student_id as c1, 
    cast(nullif(ref_10.student_id,
      (select student_id from students)
        ) as DOUBLE) as c2, 
    ref_10.student_id2 as c3
  from 
    students as ref_10
  where ((ref_10.student_id !=
-- 2026820799
 ref_10.student_id) 
      or (ref_10.student_id LIKE
-- 1159009628
 ref_10.student_id)) 
    and (ref_10.student_id MOD
-- 1544928980
 ref_10.student_id))
select  
    ref_15.c3 as c0, 
    ref_13.c0 as c1, 
    ref_13.c1 as c2, 
    ref_11.student_id as c3, 
    ref_13.c3 as c4, 
    case when ref_14.c3 LIKE
-- 950361526
 ref_14.c1 then ref_13.c1 else ref_13.c1 end
       as c5
  from 
    students as ref_11
        inner join students as ref_12
              inner join jennifer_3 as ref_13
              on (ref_12.student_id <>
-- 1129643180
 ref_12.student_id)
            left join jennifer_2 as ref_14
            on (ref_13.c1 = ref_14.c3 )
          left join jennifer_3 as ref_15
          on ((EXISTS (
                select  
                    ref_14.c3 as c0, 
                    ref_12.student_id as c1, 
                    ref_13.c2 as c2, 
                    ref_12.student_id as c3
                  from 
                    jennifer_0 as ref_16
                  where EXISTS (
                    select  
                        ref_16.c0 as c0
                      from 
                        jennifer_1 as ref_17
                      where (ref_13.c3 LIKE
-- 744970809
 ref_15.c1) 
                        and ((select student_id from students)
                             >=
-- 1184154882
 ref_13.c1)))) 
              or (ref_14.c5 is NULL))
        on (ref_11.student_id is NULL)
      left join (select  
            ref_18.student_id as c0, 
            ref_18.student_id2 as c1, 
            ref_18.student_id as c2, 
            ref_18.student_id as c3, 
            ref_18.student_id2 as c4, 
            ref_18.student_id2 as c5
          from 
            students as ref_18
          where ref_18.student_id MOD
-- 1544928980
 ref_18.student_id) as subq_1
      on (ref_12.student_id is NULL)
  where subq_1.c3 <
-- 802333329
 ref_13.c2
