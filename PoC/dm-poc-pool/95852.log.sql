WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1, 
    subq_0.c0 as c2, 
    case when (1<>1) then 37 else 37 end
       as c3, 
    subq_0.c0 as c4, 
    subq_0.c0 as c5, 
    subq_0.c0 as c6, 
    subq_0.c0 as c7
  from 
    (select  
          ref_0.student_id as c0
        from 
          students as ref_0
        where ref_0.student_id is NULL) as subq_0
  where subq_0.c0 <
-- 2066148151
 POWER
-- 1472184324
(
      cast(subq_0.c0 as DOUBLE),
      cast(subq_0.c0 as DOUBLE))), 

jennifer_1 AS (select  
    subq_1.c0 as c0
  from 
    (select  
          ref_4.student_id as c0, 
          ref_4.student_id as c1, 
          case when (((EXISTS (
                    select  
                        ref_4.student_id as c0, 
                        ref_4.student_id as c1, 
                        ref_5.student_id as c2, 
                        ref_4.student_id as c3, 
                        ref_5.student_id as c4, 
                        ref_4.student_id as c5, 
                        ref_5.student_id as c6
                      from 
                        students as ref_5
                      where ref_5.student_id LIKE
-- 543326572
 ref_4.student_id)) 
                  or ((ref_4.student_id >
-- 1339326423
 ref_4.student_id) 
                    or (ref_4.student_id >
-- 1339326423
 (select student_id from students)
                        ))) 
                and (ref_4.student_id LIKE
-- 543326572
 ref_4.student_id)) 
              and ((1=1)) then ref_4.student_id else ref_4.student_id end
             as c2
        from 
          students as ref_4
        where (ref_4.student_id MOD
-- 1553746101
 ref_4.student_id) 
          or (ref_4.student_id !=
-- 1622782493
 cast(null as DOUBLE))) as subq_1
  where ((subq_1.c0 is NULL) 
      and (subq_1.c0 <>
-- 1480032908
 cast(null as DOUBLE))) 
    or (((EXISTS (
          select  
              subq_1.c2 as c0
            from 
              students as ref_6
            where 71 is not NULL)) 
        or ((subq_1.c2 >
-- 1339326423
 subq_1.c0) 
          and ((subq_1.c0 >=
-- 865945941
 subq_1.c0) 
            or (subq_1.c2 <
-- 2066148151
 subq_1.c1)))) 
      or (subq_1.c2 >
-- 1339326423
 (select student_id from students)
          )))
select  
    subq_2.c3 as c0, 
    subq_3.c2 as c1, 
    subq_3.c1 as c2, 
    46 as c3, 
    ref_9.c0 as c4, 
    subq_3.c5 as c5, 
    subq_2.c1 as c6, 
    subq_3.c2 as c7, 
    subq_3.c4 as c8
  from 
    (select  
            (select student_id from students)
               as c0, 
            ref_8.c0 as c1, 
            ref_7.student_id as c2, 
            ref_7.student_id as c3
          from 
            students as ref_7
              inner join jennifer_1 as ref_8
              on ((ref_7.student_id <>
-- 1480032908
 ref_7.student_id) 
                  or (ref_8.c0 =
-- 871418852
 ref_8.c0))
          where (ref_8.c0 is NULL) 
            and (58 is not NULL)) as subq_2
      left join jennifer_1 as ref_9
        inner join (select  
              ref_10.student_id as c0, 
              ref_10.student_id as c1, 
              ref_10.student_id as c2, 
              ref_10.student_id as c3, 
              ref_10.student_id as c4, 
              ref_10.student_id as c5, 
              ref_10.student_id as c6, 
              (select student_id from students)
                 as c7, 
              ref_10.student_id as c8
            from 
              students as ref_10
            where (1<>1)) as subq_3
        on (ref_9.c0 = subq_3.c0 )
      on ((ref_9.c0 is not NULL) 
          or ((subq_2.c3 is NULL) 
            and (subq_3.c2 >
-- 1339326423
 ref_9.c0)))
  where subq_3.c7 =
-- 871418852
 subq_3.c2
