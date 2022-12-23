WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1
  from 
    (select  
          case when EXISTS (
              select  
                  ref_2.student_id2 as c0, 
                  ref_4.student_id as c1, 
                  ref_0.student_id2 as c2, 
                  ref_1.student_id2 as c3, 
                  ref_1.student_id2 as c4
                from 
                  students as ref_4
                where ref_1.student_id2 LIKE
-- 655819068
 ref_3.student_id2) then ref_2.student_id else ref_2.student_id end
             as c0
        from 
          students as ref_0
              left join students as ref_1
                left join students as ref_2
                on (ref_2.student_id <>
-- 1150738382
 ref_1.student_id)
              on (ref_0.student_id MOD
-- 1434655159
 ref_0.student_id)
            left join students as ref_3
            on (cast(null as DOUBLE) LIKE
-- 1345816050
 ref_2.student_id)
        where (select student_id from students)
             ==
-- 438417072
 ref_0.student_id) as subq_0
  where cast(coalesce(ROUND
-- 985509174
(
        cast(subq_0.c0 as DOUBLE),
        cast(cast(null as TEXT) as TEXT)),
      subq_0.c0) as DOUBLE) !=
-- 94852791
 subq_0.c0), 

jennifer_1 AS (select  
    REGEXP_INSTR
-- 1629779269
(
      cast(subq_1.c3 as TEXT),
      cast(ref_5.student_id as DOUBLE)) as c0, 
    subq_1.c0 as c1, 
    ref_5.student_id as c2
  from 
    students as ref_5
      left join (select  
            ref_6.student_id as c0, 
            ref_6.student_id as c1, 
            ref_6.student_id2 as c2, 
            ref_6.student_id2 as c3, 
            ref_6.student_id as c4, 
            ref_6.student_id as c5, 
            ref_6.student_id as c6
          from 
            students as ref_6
          where ref_6.student_id !=
-- 94852791
 (select student_id from students)
              ) as subq_1
      on (cast(null as DOUBLE) MOD
-- 1434655159
 subq_1.c6)
  where (subq_1.c6 =
-- 1085648095
 subq_1.c4) 
    and ((1=1))), 

jennifer_2 AS (select  
    subq_2.c0 as c0, 
    subq_2.c0 as c1, 
    subq_2.c10 as c2, 
    subq_2.c1 as c3, 
    cast(coalesce(subq_2.c0,
      subq_2.c4) as DOUBLE) as c4
  from 
    (select  
          ref_7.student_id as c0, 
          ref_7.student_id as c1, 
          ref_7.student_id as c2, 
          ref_7.student_id2 as c3, 
          ref_7.student_id as c4, 
          ref_7.student_id as c5, 
          ref_7.student_id2 as c6, 
          (select student_id2 from students)
             as c7, 
          ref_7.student_id as c8, 
          ref_7.student_id as c9, 
          ref_7.student_id2 as c10, 
          ref_7.student_id as c11
        from 
          students as ref_7
        where ref_7.student_id >
-- 1835462166
 ref_7.student_id) as subq_2
  where (1<>1))
select  
    ref_11.c0 as c0, 
    ref_11.c1 as c1
  from 
    students as ref_8
      inner join jennifer_2 as ref_9
              inner join jennifer_1 as ref_10
                inner join jennifer_0 as ref_11
                on (ref_11.c1 LIKE
-- 1345816050
 ref_10.c0)
              on ((1<>1))
            right join jennifer_0 as ref_12
            on ((ref_10.c0 is not NULL) 
                or ((1=1)))
          right join jennifer_1 as ref_13
          on ((ref_13.c2 is not NULL) 
              or (EXISTS (
                select  
                    ref_9.c4 as c0, 
                    ref_9.c2 as c1, 
                    ref_12.c0 as c2, 
                    ref_10.c1 as c3, 
                    ref_11.c1 as c4
                  from 
                    jennifer_2 as ref_14
                  where (1=1))))
        left join students as ref_15
        on (ref_15.student_id2 LIKE
-- 1588192086
 ref_12.c1)
      on ((ref_13.c2 =
-- 1085648095
 ref_9.c4) 
          or (ref_9.c3 >=
-- 1344993274
 ref_9.c1))
  where ref_11.c1 is NULL
