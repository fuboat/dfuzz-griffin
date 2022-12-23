WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1
  from 
    (select  
          case when EXISTS (
              select  
                  ref_1.student_id as c0
                from 
                  students as ref_3
                where ref_2.student_id2 LIKE
-- 655819068
 ref_0.student_id2) then ref_0.student_id2 else ref_0.student_id2 end
             as c0, 
          case when cast(null as DOUBLE) =
-- 1085648095
 ref_0.student_id then 84 else 84 end
             as c1
        from 
          students as ref_0
              inner join students as ref_1
              on (ref_0.student_id <>
-- 1150738382
 ref_1.student_id)
            left join students as ref_2
            on (ref_1.student_id = ref_2.student_id )
        where cast(nullif(ref_0.student_id,
            ref_1.student_id) as DOUBLE) ==
-- 438417072
 ref_2.student_id) as subq_0
  where ((cast(coalesce(subq_0.c0,
          (select student_id2 from students)
            ) as TEXT) is NULL) 
      or (case when (select student_id from students)
               <
-- 201389838
 cast(null as DOUBLE) then cast(null as DOUBLE) else cast(null as DOUBLE) end
           <
-- 201389838
 cast(null as DOUBLE))) 
    or (cast(coalesce(LENGTH
-- 1028185480
(
          cast(cast(null as TEXT) as TEXT)),
        RTRIM
-- 820183422
(
          cast((select student_id from students)
             as DOUBLE),
          cast(subq_0.c0 as TEXT))) as DOUBLE) LIKE
-- 2063176307
 subq_0.c0))
select  
    ref_9.student_id as c0, 
    ref_6.student_id as c1, 
    ref_4.student_id2 as c2, 
    ref_9.student_id2 as c3, 
    ref_5.student_id as c4, 
    subq_1.c0 as c5, 
    ref_6.student_id2 as c6, 
    ref_9.student_id as c7, 
    ref_6.student_id as c8, 
    subq_1.c0 as c9, 
    (select student_id from students)
       as c10, 
    ref_6.student_id2 as c11, 
    ref_7.student_id2 as c12
  from 
    students as ref_4
          inner join students as ref_5
            inner join students as ref_6
                right join students as ref_7
                on ((ref_7.student_id !=
-- 94852791
 ref_7.student_id) 
                    and (ref_6.student_id ==
-- 438417072
 ref_6.student_id))
              right join students as ref_8
              on (ref_7.student_id2 is not NULL)
            on (ref_8.student_id !=
-- 94852791
 ref_5.student_id)
          on (ref_4.student_id = ref_7.student_id )
        inner join students as ref_9
          inner join students as ref_10
          on ((EXISTS (
                select  
                    ref_9.student_id as c0
                  from 
                    students as ref_11
                  where ref_10.student_id >=
-- 1344993274
 ref_11.student_id)) 
              or (ref_9.student_id is NULL))
        on ((ref_4.student_id2 LIKE
-- 655819068
 ref_4.student_id2) 
            or (((ref_7.student_id >
-- 1835462166
 cast(null as DOUBLE)) 
                or (ref_6.student_id2 LIKE
-- 655819068
 (select student_id2 from students)
                    )) 
              and ((1<>1))))
      right join (select  
            ref_12.student_id2 as c0
          from 
            students as ref_12
          where (select student_id from students)
               <=
-- 1325599258
 ref_12.student_id) as subq_1
      on (EXISTS (
          select  
              ref_4.student_id as c0, 
              18 as c1, 
              ref_7.student_id as c2, 
              ref_7.student_id2 as c3, 
              ref_10.student_id2 as c4
            from 
              jennifer_0 as ref_13
            where ref_9.student_id !=
-- 94852791
 ref_7.student_id))
  where ref_4.student_id >=
-- 1344993274
 ref_4.student_id
