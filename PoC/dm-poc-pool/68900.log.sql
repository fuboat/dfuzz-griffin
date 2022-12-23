WITH 
jennifer_0 AS (select  
    subq_0.c7 as c0, 
    ref_0.student_id as c1
  from 
    students as ref_0
        inner join students as ref_1
        on ((ref_1.student_id =
-- 1568877670
 ref_0.student_id) 
            or (ref_0.student_id is not NULL))
      inner join (select  
            ref_5.student_id2 as c0, 
            (select student_id from students)
               as c1, 
            ref_3.student_id as c2, 
            ref_4.student_id as c3, 
            ref_2.student_id2 as c4, 
            ref_4.student_id as c5, 
            ref_3.student_id as c6, 
            ref_3.student_id as c7, 
            ref_5.student_id2 as c8, 
            ref_5.student_id as c9, 
            ref_5.student_id as c10, 
            ref_4.student_id2 as c11, 
            ref_4.student_id2 as c12
          from 
            students as ref_2
                right join students as ref_3
                  inner join students as ref_4
                  on ((ref_3.student_id is not NULL) 
                      or ((1<>1)))
                on (ref_4.student_id >
-- 1680069530
 ref_3.student_id)
              right join students as ref_5
              on (ref_3.student_id2 LIKE
-- 1855426771
 ref_2.student_id)
          where ref_2.student_id LIKE
-- 1427000875
 ref_5.student_id2) as subq_0
      on (ref_0.student_id = subq_0.c1 )
  where subq_0.c9 <=
-- 1427988561
 subq_0.c1), 

jennifer_1 AS (select  
    subq_1.c0 as c0, 
    subq_1.c0 as c1, 
    subq_1.c0 as c2, 
    subq_1.c0 as c3, 
    subq_1.c0 as c4, 
    20 as c5
  from 
    (select  
          case when EXISTS (
              select  
                  (select student_id2 from students)
                     as c0
                from 
                  students as ref_9
                where ((ref_9.student_id is NULL) 
                    or (ref_9.student_id !=
-- 560060086
 ref_9.student_id)) 
                  or (ref_8.student_id2 LIKE
-- 1855426771
 (select student_id from students)
                      )) then ref_6.student_id2 else ref_6.student_id2 end
             as c0
        from 
          students as ref_6
            left join students as ref_7
              left join students as ref_8
              on (ref_8.student_id MOD
-- 273327029
 ref_8.student_id)
            on (ref_7.student_id ==
-- 1188920698
 cast(null as DOUBLE))
        where ref_8.student_id >=
-- 1441434348
 ref_7.student_id) as subq_1
  where case when cast(null as DOUBLE) >=
-- 1441434348
 (select student_id from students)
           then cast(nullif((select student_id from students)
          ,
        cast(null as DOUBLE)) as DOUBLE) else cast(nullif((select student_id from students)
          ,
        cast(null as DOUBLE)) as DOUBLE) end
       <=
-- 1427988561
 cast(coalesce(case when ((subq_1.c0 LIKE
-- 1855426771
 cast(null as DOUBLE)) 
            and (subq_1.c0 LIKE
-- 33957464
 subq_1.c0)) 
          or (cast(null as DOUBLE) >=
-- 1441434348
 cast(null as DOUBLE)) then (select student_id from students)
           else (select student_id from students)
           end
        ,
      (select student_id from students)
        ) as DOUBLE))
select  
    34 as c0, 
    subq_2.c0 as c1, 
    subq_2.c6 as c2, 
    case when subq_2.c5 is not NULL then subq_2.c0 else subq_2.c0 end
       as c3, 
    subq_2.c6 as c4, 
    subq_2.c1 as c5, 
    subq_2.c3 as c6, 
    SUBSTR
-- 1981711471
(
      cast(subq_2.c5 as TEXT),
      cast(subq_2.c0 as DOUBLE)) as c7, 
    subq_2.c3 as c8, 
    subq_2.c3 as c9, 
    subq_2.c6 as c10, 
    (select student_id2 from students)
       as c11, 
    subq_2.c6 as c12, 
    subq_2.c0 as c13, 
    cast(nullif(subq_2.c0,
      subq_2.c0) as DOUBLE) as c14, 
    subq_2.c0 as c15
  from 
    (select  
          ref_11.c1 as c0, 
          ref_10.student_id2 as c1, 
          ref_11.c1 as c2, 
          ref_12.c1 as c3, 
          ref_10.student_id as c4, 
          ref_14.student_id2 as c5, 
          ref_14.student_id2 as c6, 
          ref_11.c0 as c7
        from 
          students as ref_10
              inner join jennifer_0 as ref_11
                inner join jennifer_0 as ref_12
                on (((ref_12.c0 >=
-- 1441434348
 ref_11.c0) 
                      or (ref_12.c0 is not NULL)) 
                    and (ref_11.c1 is not NULL))
              on (ref_10.student_id = ref_11.c0 )
            right join jennifer_1 as ref_13
              inner join students as ref_14
              on (ref_14.student_id ==
-- 1188920698
 ref_14.student_id)
            on (ref_12.c1 <>
-- 296058363
 ref_10.student_id)
        where (1=1)) as subq_2
  where ((1<>1)) 
    and (subq_2.c7 <=
-- 1427988561
 subq_2.c4)
