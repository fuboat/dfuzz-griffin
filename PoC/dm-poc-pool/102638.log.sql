WITH 
jennifer_0 AS (select  
    ref_2.student_id2 as c0, 
    subq_0.c0 as c1, 
    subq_0.c0 as c2, 
    ref_3.student_id2 as c3, 
    case when (ref_0.student_id2 is NULL) 
        or (subq_0.c0 >
-- 358264653
 ref_4.student_id) then ref_4.student_id else ref_4.student_id end
       as c4
  from 
    students as ref_0
      left join (select  
              ref_1.student_id as c0
            from 
              students as ref_1
            where ref_1.student_id !=
-- 1909621712
 ref_1.student_id) as subq_0
        inner join students as ref_2
            inner join students as ref_3
            on (ref_3.student_id <>
-- 1811115790
 ref_3.student_id)
          inner join students as ref_4
          on ((1<>1))
        on (subq_0.c0 ==
-- 650963977
 ref_3.student_id)
      on (ref_3.student_id2 is NULL)
  where subq_0.c0 ==
-- 650963977
 ref_4.student_id), 

jennifer_1 AS (select  
    subq_1.c6 as c0, 
    subq_1.c5 as c1
  from 
    (select  
          ref_5.student_id2 as c0, 
          ref_5.student_id as c1, 
          ref_5.student_id2 as c2, 
          ref_5.student_id as c3, 
          ref_5.student_id as c4, 
          ref_5.student_id as c5, 
          ref_5.student_id2 as c6, 
          case when (select student_id from students)
                 >
-- 358264653
 ref_5.student_id then ref_5.student_id else ref_5.student_id end
             as c7, 
          30 as c8
        from 
          students as ref_5
        where ((select student_id2 from students)
               is not NULL) 
          and (ref_5.student_id >
-- 358264653
 ref_5.student_id)) as subq_1
  where (1=1)), 

jennifer_2 AS (select  
    subq_2.c1 as c0, 
    subq_2.c1 as c1, 
    subq_2.c1 as c2, 
    (select student_id2 from students)
       as c3
  from 
    (select  
          (select student_id2 from students)
             as c0, 
          case when (EXISTS (
                select  
                    ref_7.student_id2 as c0, 
                    ref_7.student_id as c1, 
                    89 as c2
                  from 
                    students as ref_7
                  where (ref_7.student_id >
-- 358264653
 ref_7.student_id) 
                    or (((1=1)) 
                      or (((ref_6.student_id2 LIKE
-- 804278778
 ref_6.student_id) 
                          and (((ref_7.student_id >=
-- 261022407
 ref_6.student_id) 
                              and (ref_7.student_id >
-- 358264653
 ref_7.student_id)) 
                            or ((select student_id from students)
                                 >
-- 358264653
 ref_6.student_id))) 
                        or (ref_7.student_id MOD
-- 987223698
 ref_6.student_id))))) 
              or (ref_6.student_id ==
-- 650963977
 ref_6.student_id) then ref_6.student_id2 else ref_6.student_id2 end
             as c1
        from 
          students as ref_6
        where ref_6.student_id <
-- 1236572484
 (select student_id from students)
            ) as subq_2
  where case when FIELD
-- 278192508
(
          cast(case when cast(null as DOUBLE) LIKE
-- 1286067523
 cast(null as DOUBLE) then cast(null as DOUBLE) else cast(null as DOUBLE) end
             as DOUBLE),
          cast(cast(null as DOUBLE) as DOUBLE)) !=
-- 1909621712
 (select student_id from students)
           then IFNULL
-- 854620463
(
        cast(subq_2.c1 as TEXT),
        cast(case when (select student_id from students)
               LIKE
-- 1286067523
 (select student_id from students)
               then cast(null as DOUBLE) else cast(null as DOUBLE) end
           as DOUBLE)) else IFNULL
-- 854620463
(
        cast(subq_2.c1 as TEXT),
        cast(case when (select student_id from students)
               LIKE
-- 1286067523
 (select student_id from students)
               then cast(null as DOUBLE) else cast(null as DOUBLE) end
           as DOUBLE)) end
       <
-- 1236572484
 case when subq_2.c1 is not NULL then (select student_id from students)
         else (select student_id from students)
         end
      )
select  
    ref_8.c2 as c0, 
    ref_8.c0 as c1, 
    (select student_id2 from students)
       as c2, 
    ref_8.c3 as c3, 
    ref_8.c1 as c4, 
    ref_8.c3 as c5, 
    ref_8.c1 as c6, 
    ref_8.c0 as c7, 
    ref_8.c2 as c8, 
    ref_8.c2 as c9, 
    ref_8.c1 as c10, 
    ref_8.c2 as c11, 
    ref_8.c4 as c12, 
    ref_8.c4 as c13, 
    ref_8.c4 as c14, 
    ref_8.c3 as c15, 
    case when ref_8.c2 >
-- 358264653
 ref_8.c2 then case when EXISTS (
          select  
              ref_9.c1 as c0, 
              ref_8.c3 as c1, 
              ref_9.c1 as c2, 
              ref_9.c1 as c3, 
              ref_9.c2 as c4, 
              ref_8.c0 as c5
            from 
              jennifer_2 as ref_9
            where (1<>1)) then ref_8.c3 else ref_8.c3 end
         else case when EXISTS (
          select  
              ref_9.c1 as c0, 
              ref_8.c3 as c1, 
              ref_9.c1 as c2, 
              ref_9.c1 as c3, 
              ref_9.c2 as c4, 
              ref_8.c0 as c5
            from 
              jennifer_2 as ref_9
            where (1<>1)) then ref_8.c3 else ref_8.c3 end
         end
       as c16, 
    case when 63 is not NULL then (select student_id2 from students)
         else (select student_id2 from students)
         end
       as c17
  from 
    jennifer_0 as ref_8
  where (select student_id from students)
       =
-- 72519481
 ref_8.c2
