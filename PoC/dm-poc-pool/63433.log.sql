WITH 
jennifer_0 AS (select  
    case when ref_0.student_id2 LIKE
-- 1049077909
 ref_0.student_id2 then ref_0.student_id2 else ref_0.student_id2 end
       as c0, 
    ref_0.student_id as c1, 
    ref_0.student_id2 as c2, 
    LOCALTIME
-- 1724855431
(
      cast(ref_0.student_id as DOUBLE)) as c3, 
    ref_0.student_id as c4, 
    ref_0.student_id2 as c5, 
    ref_0.student_id2 as c6, 
    ref_0.student_id as c7, 
    ref_0.student_id2 as c8, 
    ref_0.student_id2 as c9, 
    ref_0.student_id2 as c10, 
    RIGHT
-- 1489428388
(
      cast(ref_0.student_id as DOUBLE),
      cast(ref_0.student_id as DOUBLE)) as c11, 
    ref_0.student_id2 as c12, 
    ref_0.student_id2 as c13
  from 
    students as ref_0
  where ((1<>1)) 
    or (ref_0.student_id >=
-- 1360240061
 cast(coalesce(ref_0.student_id,
        ref_0.student_id) as DOUBLE))), 

jennifer_1 AS (select  
    ref_3.student_id2 as c0, 
    ref_3.student_id2 as c1, 
    case when subq_0.c1 is not NULL then ref_4.student_id2 else ref_4.student_id2 end
       as c2, 
    69 as c3
  from 
    (select  
              ref_2.student_id2 as c0, 
              ref_2.student_id2 as c1, 
              ref_1.student_id2 as c2, 
              ref_2.student_id2 as c3, 
              ref_2.student_id2 as c4
            from 
              students as ref_1
                inner join students as ref_2
                on ((1<>1))
            where ((1=1)) 
              and (ref_2.student_id is NULL)) as subq_0
        left join students as ref_3
        on ((1<>1))
      left join students as ref_4
      on ((1<>1))
  where (ref_3.student_id ==
-- 934472577
 ref_4.student_id) 
    or ((ref_4.student_id LIKE
-- 1336429677
 subq_0.c3) 
      or ((subq_0.c0 LIKE
-- 1049077909
 subq_0.c4) 
        and ((EXISTS (
            select  
                subq_0.c2 as c0, 
                ref_5.student_id as c1, 
                ref_5.student_id2 as c2, 
                subq_0.c3 as c3, 
                ref_5.student_id as c4, 
                ref_3.student_id2 as c5, 
                subq_0.c0 as c6, 
                subq_0.c0 as c7
              from 
                students as ref_5
              where ref_5.student_id <
-- 1760772073
 ref_3.student_id)) 
          or (EXISTS (
            select  
                ref_3.student_id2 as c0, 
                ref_4.student_id as c1, 
                subq_0.c0 as c2, 
                (select student_id from students)
                   as c3, 
                subq_0.c2 as c4
              from 
                students as ref_6
              where ref_3.student_id >=
-- 1360240061
 ref_3.student_id)))))), 

jennifer_2 AS (select  
    subq_1.c0 as c0, 
    subq_1.c1 as c1, 
    cast(coalesce(subq_1.c1,
      subq_1.c0) as DOUBLE) as c2
  from 
    (select  
          case when EXISTS (
              select  
                  ref_8.student_id2 as c0, 
                  ref_8.student_id2 as c1, 
                  ref_8.student_id as c2, 
                  ref_8.student_id2 as c3, 
                  (select student_id2 from students)
                     as c4, 
                  ref_8.student_id2 as c5, 
                  ref_7.student_id2 as c6, 
                  ref_8.student_id2 as c7, 
                  10 as c8, 
                  ref_8.student_id2 as c9, 
                  ref_7.student_id as c10, 
                  ref_7.student_id2 as c11, 
                  10 as c12, 
                  ref_8.student_id as c13, 
                  ref_7.student_id2 as c14, 
                  (select student_id2 from students)
                     as c15, 
                  ref_8.student_id2 as c16
                from 
                  students as ref_8
                where (ref_8.student_id2 is NULL) 
                  and ((select student_id from students)
                       LIKE
-- 516600515
 ref_7.student_id)) then ref_7.student_id else ref_7.student_id end
             as c0, 
          ref_7.student_id as c1
        from 
          students as ref_7
        where ref_7.student_id LIKE
-- 1336429677
 ref_7.student_id2) as subq_1
  where cast(coalesce(case when cast(coalesce(cast(null as TEXT),
            (select student_id2 from students)
              ) as TEXT) LIKE
-- 1437781094
 subq_1.c1 then (select student_id2 from students)
           else (select student_id2 from students)
           end
        ,
      case when (cast(null as TEXT) LIKE
-- 1437781094
 subq_1.c0) 
          and (subq_1.c0 !=
-- 1841048024
 subq_1.c0) then case when subq_1.c0 LIKE
-- 1336429677
 (select student_id2 from students)
               then (select student_id2 from students)
             else (select student_id2 from students)
             end
           else case when subq_1.c0 LIKE
-- 1336429677
 (select student_id2 from students)
               then (select student_id2 from students)
             else (select student_id2 from students)
             end
           end
        ) as TEXT) LIKE
-- 1437781094
 subq_1.c1)
select  
    subq_2.c1 as c0, 
    subq_3.c1 as c1, 
    subq_3.c1 as c2, 
    subq_3.c2 as c3, 
    subq_3.c0 as c4, 
    subq_3.c0 as c5, 
    (select student_id from students)
       as c6, 
    subq_2.c2 as c7
  from 
    (select  
            ref_9.c11 as c0, 
            ref_9.c8 as c1, 
            ref_9.c1 as c2, 
            ref_9.c5 as c3, 
            (select student_id2 from students)
               as c4
          from 
            jennifer_0 as ref_9
          where (ref_9.c7 MOD
-- 1913233071
 ref_9.c7) 
            or ((1<>1))) as subq_2
      inner join (select  
            ref_10.c2 as c0, 
            ref_10.c1 as c1, 
            ref_10.c1 as c2
          from 
            jennifer_2 as ref_10
          where (ref_10.c2 <>
-- 438328392
 ref_10.c2) 
            or (ref_10.c2 LIKE
-- 1336429677
 (select student_id2 from students)
                )) as subq_3
      on (subq_3.c2 <=
-- 495051820
 subq_3.c0)
  where subq_3.c0 MOD
-- 1913233071
 subq_3.c0
