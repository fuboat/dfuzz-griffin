WITH 
jennifer_0 AS (select  
    ref_0.student_id as c0, 
    ref_0.student_id as c1, 
    ref_0.student_id2 as c2, 
    ref_0.student_id2 as c3, 
    cast(coalesce(ref_0.student_id2,
      ref_0.student_id2) as TEXT) as c4, 
    11 as c5, 
    ref_0.student_id as c6
  from 
    students as ref_0
  where ref_0.student_id <
-- 503320171
 ref_0.student_id), 

jennifer_1 AS (select  
    ref_1.student_id2 as c0, 
    ref_1.student_id2 as c1, 
    ref_1.student_id2 as c2, 
    cast(nullif(72,
      case when ref_1.student_id LIKE
-- 1967075485
 ref_1.student_id then cast(coalesce(41,
          51) as INT) else cast(coalesce(41,
          51) as INT) end
        ) as INT) as c3, 
    ref_1.student_id2 as c4, 
    ref_1.student_id2 as c5, 
    ref_1.student_id2 as c6, 
    ref_1.student_id as c7, 
    ref_1.student_id as c8, 
    ref_1.student_id2 as c9, 
    ref_1.student_id2 as c10, 
    ref_1.student_id2 as c11
  from 
    students as ref_1
  where case when (ref_1.student_id =
-- 1429108514
 ref_1.student_id) 
        or (ref_1.student_id =
-- 1429108514
 ref_1.student_id) then ref_1.student_id2 else ref_1.student_id2 end
       LIKE
-- 2032860544
 ref_1.student_id), 

jennifer_2 AS (select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1
  from 
    (select  
          case when (EXISTS (
                select  
                    ref_3.student_id2 as c0, 
                    ref_3.student_id as c1, 
                    ref_2.student_id as c2, 
                    ref_2.student_id as c3, 
                    ref_3.student_id2 as c4, 
                    ref_3.student_id as c5, 
                    ref_2.student_id2 as c6, 
                    ref_2.student_id2 as c7, 
                    ref_3.student_id2 as c8, 
                    ref_3.student_id2 as c9
                  from 
                    students as ref_3
                  where (ref_3.student_id LIKE
-- 1967075485
 ref_3.student_id) 
                    or (ref_2.student_id2 LIKE
-- 623840544
 ref_3.student_id2))) 
              or ((1<>1)) then ref_2.student_id2 else ref_2.student_id2 end
             as c0
        from 
          students as ref_2
        where ref_2.student_id <
-- 503320171
 case when (ref_2.student_id >
-- 181814414
 ref_2.student_id) 
              or (EXISTS (
                select  
                    21 as c0, 
                    ref_2.student_id2 as c1, 
                    ref_4.student_id as c2, 
                    ref_2.student_id2 as c3, 
                    ref_4.student_id as c4, 
                    ref_2.student_id2 as c5, 
                    ref_2.student_id2 as c6, 
                    ref_4.student_id as c7, 
                    ref_4.student_id2 as c8, 
                    ref_4.student_id2 as c9, 
                    ref_4.student_id2 as c10, 
                    ref_2.student_id as c11, 
                    ref_2.student_id as c12
                  from 
                    students as ref_4
                  where ref_2.student_id2 LIKE
-- 2032860544
 ref_2.student_id)) then ref_2.student_id else ref_2.student_id end
            ) as subq_0
  where ((cast(coalesce((select student_id from students)
            ,
          (select student_id from students)
            ) as DOUBLE) ==
-- 699780395
 (select student_id from students)
          ) 
      and (cast(null as DOUBLE) <>
-- 1454224134
 cast(null as DOUBLE))) 
    or ((cast(null as DOUBLE) LIKE
-- 1967075485
 cast(nullif(case when subq_0.c0 is NULL then cast(null as DOUBLE) else cast(null as DOUBLE) end
            ,
          cast(nullif((select student_id from students)
              ,
            cast(null as DOUBLE)) as DOUBLE)) as DOUBLE)) 
      or (subq_0.c0 LIKE
-- 2032860544
 case when (subq_0.c0 is NULL) 
            and (subq_0.c0 is not NULL) then cast(null as DOUBLE) else cast(null as DOUBLE) end
          )))
select  
    ref_7.c1 as c0, 
    ref_7.c1 as c1, 
    ref_7.c0 as c2, 
    case when ((1<>1)) 
        or (subq_1.c6 is NULL) then ref_8.student_id else ref_8.student_id end
       as c3, 
    ref_7.c1 as c4, 
    ref_8.student_id2 as c5, 
    ref_7.c0 as c6, 
    ref_8.student_id as c7, 
    63 as c8, 
    ref_6.student_id2 as c9, 
    ref_6.student_id as c10, 
    (select student_id from students)
       as c11
  from 
    (select  
                ref_5.c5 as c0, 
                ref_5.c2 as c1, 
                ref_5.c0 as c2, 
                ref_5.c9 as c3, 
                ref_5.c7 as c4, 
                ref_5.c10 as c5, 
                ref_5.c0 as c6
              from 
                jennifer_1 as ref_5
              where ((select student_id2 from students)
                     LIKE
-- 2032860544
 ref_5.c7) 
                or ((ref_5.c8 ==
-- 699780395
 cast(null as DOUBLE)) 
                  or ((1=1)))) as subq_1
          left join students as ref_6
          on (ref_6.student_id <>
-- 1454224134
 ref_6.student_id)
        inner join jennifer_2 as ref_7
        on ((ref_7.c1 LIKE
-- 2032860544
 subq_1.c4) 
            and (subq_1.c5 is NULL))
      left join students as ref_8
      on ((1=1))
  where ref_6.student_id ==
-- 699780395
 cast(null as DOUBLE)
