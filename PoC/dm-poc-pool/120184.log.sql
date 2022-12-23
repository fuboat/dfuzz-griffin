WITH 
jennifer_0 AS (select  
    case when 36 is NULL then cast(coalesce(subq_0.c0,
        subq_0.c0) as TEXT) else cast(coalesce(subq_0.c0,
        subq_0.c0) as TEXT) end
       as c0, 
    subq_0.c0 as c1, 
    subq_0.c0 as c2, 
    case when (select student_id from students)
           <
-- 2000235873
 case when cast(null as DOUBLE) <=
-- 1275102951
 (select student_id from students)
               then LEAST
-- 621031862
(
            cast(subq_0.c0 as TEXT),
            cast(cast(null as DOUBLE) as DOUBLE)) else LEAST
-- 621031862
(
            cast(subq_0.c0 as TEXT),
            cast(cast(null as DOUBLE) as DOUBLE)) end
           then subq_0.c0 else subq_0.c0 end
       as c3, 
    subq_0.c0 as c4, 
    subq_0.c0 as c5
  from 
    (select  
          case when EXISTS (
              select  
                  ref_1.student_id as c0, 
                  ref_1.student_id2 as c1, 
                  ref_1.student_id2 as c2, 
                  ref_0.student_id2 as c3
                from 
                  students as ref_2
                where (EXISTS (
                    select  
                        ref_3.student_id as c0, 
                        ref_1.student_id2 as c1, 
                        ref_2.student_id as c2, 
                        ref_1.student_id2 as c3, 
                        ref_3.student_id as c4, 
                        ref_0.student_id as c5, 
                        50 as c6, 
                        ref_0.student_id as c7, 
                        ref_3.student_id2 as c8, 
                        ref_1.student_id as c9, 
                        ref_2.student_id2 as c10, 
                        ref_0.student_id as c11
                      from 
                        students as ref_3
                      where ref_1.student_id <
-- 2000235873
 ref_0.student_id)) 
                  or ((select student_id from students)
                       LIKE
-- 1603104769
 ref_0.student_id)) then (select student_id2 from students)
               else (select student_id2 from students)
               end
             as c0
        from 
          students as ref_0
            right join students as ref_1
            on (ref_1.student_id is not NULL)
        where ((ref_0.student_id LIKE
-- 2038343554
 ref_1.student_id2) 
            or ((1<>1))) 
          or (ref_1.student_id <>
-- 1519505264
 ref_0.student_id)) as subq_0
  where (EXISTS (
      select  
          subq_0.c0 as c0
        from 
          students as ref_4
        where (1=1))) 
    and (REGEXP_SUBSTR
-- 1227930366
(
        cast(subq_0.c0 as TEXT),
        cast(subq_0.c0 as TEXT)) <
-- 2000235873
 case when subq_0.c0 is NULL then (select student_id from students)
           else (select student_id from students)
           end
        ))
select  
    (select student_id2 from students)
       as c0, 
    ref_5.c0 as c1, 
    ref_5.c4 as c2, 
    case when case when (select student_id from students)
               >
-- 450745861
 (select student_id from students)
               then cast(null as DOUBLE) else cast(null as DOUBLE) end
           >
-- 450745861
 RTRIM
-- 406265481
(
          cast(ref_5.c5 as TEXT),
          cast(cast(null as DOUBLE) as DOUBLE)) then ref_5.c2 else ref_5.c2 end
       as c3, 
    ref_5.c4 as c4, 
    ref_5.c4 as c5, 
    ref_5.c2 as c6
  from 
    jennifer_0 as ref_5
  where ((cast(null as DOUBLE) LIKE
-- 1603104769
 cast(null as DOUBLE)) 
      and (ref_5.c2 is not NULL)) 
    and (EXISTS (
      select  
          57 as c0, 
          ref_5.c2 as c1, 
          case when ((select student_id from students)
                   <>
-- 1519505264
 (select student_id from students)
                  ) 
              or ((EXISTS (
                  select  
                      46 as c0
                    from 
                      students as ref_7
                    where (ref_6.c3 is not NULL) 
                      or (((1<>1)) 
                        and (ref_7.student_id >
-- 450745861
 ref_7.student_id)))) 
                and (ref_5.c5 is NULL)) then (select student_id2 from students)
               else (select student_id2 from students)
               end
             as c2, 
          ref_6.c1 as c3, 
          ref_5.c5 as c4, 
          ref_5.c2 as c5, 
          ref_5.c1 as c6
        from 
          jennifer_0 as ref_6
        where (select student_id from students)
             >
-- 450745861
 (select student_id from students)
            ))
