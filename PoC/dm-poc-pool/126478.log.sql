WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0, 
    ref_1.student_id2 as c1, 
    ref_1.student_id2 as c2, 
    ref_1.student_id2 as c3, 
    subq_0.c0 as c4, 
    cast(nullif((select student_id from students)
        ,
      (select student_id from students)
        ) as DOUBLE) as c5, 
    subq_0.c0 as c6
  from 
    (select  
            ref_0.student_id2 as c0, 
            ref_0.student_id2 as c1, 
            ref_0.student_id2 as c2, 
            ref_0.student_id2 as c3, 
            (select student_id2 from students)
               as c4
          from 
            students as ref_0
          where ref_0.student_id is NULL) as subq_0
      left join students as ref_1
      on ((ref_1.student_id >=
-- 547224425
 cast(null as DOUBLE)) 
          or (((ref_1.student_id MOD
-- 1286325968
 (select student_id from students)
                  ) 
              or (EXISTS (
                select  
                    subq_0.c3 as c0
                  from 
                    students as ref_2
                  where (cast(null as DOUBLE) !=
-- 1252278825
 ref_2.student_id) 
                    or (ref_2.student_id LIKE
-- 188330210
 ref_1.student_id)))) 
            or (29 is NULL)))
  where ref_1.student_id2 is NULL), 

jennifer_1 AS (select  
    case when (ref_4.student_id MOD
-- 1286325968
 subq_1.c2) 
        or ((ref_4.student_id2 LIKE
-- 752138887
 ref_4.student_id) 
          or (ref_4.student_id LIKE
-- 188330210
 subq_1.c5)) then subq_1.c3 else subq_1.c3 end
       as c0, 
    ref_4.student_id as c1, 
    ref_4.student_id2 as c2, 
    ref_4.student_id2 as c3, 
    subq_1.c0 as c4, 
    case when subq_1.c5 LIKE
-- 1930703970
 ref_4.student_id2 then subq_1.c1 else subq_1.c1 end
       as c5, 
    ref_4.student_id as c6, 
    ref_4.student_id2 as c7, 
    ref_4.student_id as c8
  from 
    students as ref_3
      right join students as ref_4
        left join (select  
              ref_5.student_id2 as c0, 
              ref_5.student_id2 as c1, 
              ref_5.student_id as c2, 
              90 as c3, 
              ref_5.student_id as c4, 
              ref_5.student_id as c5
            from 
              students as ref_5
            where ref_5.student_id2 LIKE
-- 752138887
 ref_5.student_id) as subq_1
        on ((1=1))
      on (subq_1.c0 LIKE
-- 320610556
 subq_1.c0)
  where ref_4.student_id <
-- 1018238965
 ref_4.student_id), 

jennifer_2 AS (select  
    subq_2.c5 as c0, 
    (select student_id2 from students)
       as c1, 
    LEFT
-- 245174342
(
      cast(subq_3.c1 as TEXT),
      cast(subq_3.c0 as DOUBLE)) as c2, 
    subq_3.c0 as c3
  from 
    (select  
            ref_7.student_id2 as c0, 
            ref_6.student_id as c1, 
            ref_7.student_id as c2, 
            61 as c3, 
            ref_6.student_id as c4, 
            ref_6.student_id as c5
          from 
            students as ref_6
              inner join students as ref_7
              on (EXISTS (
                  select  
                      ref_8.student_id as c0, 
                      ref_6.student_id as c1, 
                      ref_6.student_id as c2, 
                      ref_8.student_id as c3, 
                      ref_6.student_id2 as c4
                    from 
                      students as ref_8
                    where ref_6.student_id <>
-- 8716185
 ref_6.student_id))
          where (ref_7.student_id <=
-- 1019192061
 ref_6.student_id) 
            and (ref_6.student_id <>
-- 8716185
 ref_7.student_id)) as subq_2
      left join (select  
            ref_9.student_id as c0, 
            ref_9.student_id2 as c1
          from 
            students as ref_9
          where (ref_9.student_id LIKE
-- 188330210
 ref_9.student_id) 
            or (ref_9.student_id is NULL)) as subq_3
      on (subq_3.c0 LIKE
-- 1930703970
 subq_2.c0)
  where subq_2.c1 LIKE
-- 188330210
 subq_2.c1), 

jennifer_3 AS (select  
    subq_4.c1 as c0, 
    subq_4.c0 as c1, 
    subq_4.c1 as c2, 
    subq_4.c1 as c3, 
    subq_4.c0 as c4
  from 
    (select  
          case when (EXISTS (
                select  
                    ref_12.student_id2 as c0, 
                    ref_11.student_id2 as c1, 
                    ref_12.student_id as c2
                  from 
                    students as ref_14
                  where ref_10.student_id2 LIKE
-- 752138887
 (select student_id from students)
                      )) 
              and (((1=1)) 
                or (ref_11.student_id LIKE
-- 188330210
 ref_12.student_id)) then ref_11.student_id else ref_11.student_id end
             as c0, 
          ref_12.student_id as c1, 
          ref_11.student_id2 as c2
        from 
          students as ref_10
            inner join students as ref_11
                inner join students as ref_12
                on ((ref_12.student_id is NULL) 
                    or ((ref_12.student_id !=
-- 1252278825
 (select student_id from students)
                          ) 
                      or ((1=1))))
              inner join students as ref_13
              on (ref_11.student_id is NULL)
            on ((1<>1))
        where (ref_12.student_id is not NULL) 
          or (ref_12.student_id LIKE
-- 188330210
 ref_11.student_id)) as subq_4
  where ((subq_4.c0 =
-- 1843513546
 subq_4.c0) 
      or (subq_4.c0 <
-- 1018238965
 subq_4.c0)) 
    or ((subq_4.c0 is NULL) 
      and (subq_4.c1 MOD
-- 1286325968
 subq_4.c0)))
select  
    case when (EXISTS (
          select  
              (select student_id from students)
                 as c0, 
              ref_17.c4 as c1, 
              subq_5.c8 as c2, 
              subq_5.c0 as c3, 
              ref_17.c0 as c4
            from 
              jennifer_3 as ref_17
            where (1=1))) 
        or (subq_5.c3 =
-- 1843513546
 subq_5.c1) then cast(coalesce(subq_5.c9,
        subq_5.c12) as TEXT) else cast(coalesce(subq_5.c9,
        subq_5.c12) as TEXT) end
       as c0, 
    subq_5.c0 as c1, 
    subq_5.c8 as c2, 
    subq_5.c12 as c3
  from 
    (select  
          ref_15.student_id as c0, 
          ref_16.c5 as c1, 
          ref_16.c4 as c2, 
          ref_15.student_id as c3, 
          ref_15.student_id as c4, 
          54 as c5, 
          ref_16.c1 as c6, 
          ref_15.student_id as c7, 
          25 as c8, 
          ref_16.c6 as c9, 
          ref_16.c5 as c10, 
          ref_15.student_id2 as c11, 
          ref_16.c2 as c12
        from 
          students as ref_15
            left join jennifer_0 as ref_16
            on ((ref_15.student_id2 is not NULL) 
                and (ref_15.student_id =
-- 1843513546
 ref_16.c5))
        where (((1<>1)) 
            and (cast(null as DOUBLE) <>
-- 8716185
 ref_16.c5)) 
          or ((select student_id from students)
               >
-- 1877365898
 ref_15.student_id)) as subq_5
  where subq_5.c3 <>
-- 8716185
 case when ((1<>1)) 
        and ((subq_5.c7 <
-- 1018238965
 subq_5.c10) 
          and (subq_5.c0 =
-- 1843513546
 subq_5.c0)) then subq_5.c3 else subq_5.c3 end
      
