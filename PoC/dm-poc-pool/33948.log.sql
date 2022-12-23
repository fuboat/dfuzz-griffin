WITH 
jennifer_0 AS (select  
    cast(nullif(ref_0.student_id,
      ref_0.student_id) as DOUBLE) as c0, 
    ref_0.student_id as c1, 
    ref_0.student_id2 as c2, 
    ref_0.student_id2 as c3
  from 
    students as ref_0
  where ref_0.student_id is NULL), 

jennifer_1 AS (select  
    subq_0.c0 as c0
  from 
    (select  
          ref_1.student_id2 as c0, 
          77 as c1, 
          ref_1.student_id2 as c2, 
          case when EXISTS (
              select  
                  ref_2.student_id as c0, 
                  ref_1.student_id as c1
                from 
                  students as ref_2
                where ref_1.student_id2 LIKE
-- 2044897763
 ref_2.student_id2) then ref_1.student_id else ref_1.student_id end
             as c3, 
          ref_1.student_id as c4, 
          ref_1.student_id2 as c5
        from 
          students as ref_1
        where (((cast(null as DOUBLE) <>
-- 719885386
 (select student_id from students)
                  ) 
              or (ref_1.student_id =
-- 1649760492
 ref_1.student_id)) 
            or (ref_1.student_id <>
-- 719885386
 ref_1.student_id)) 
          or (ref_1.student_id LIKE
-- 783368690
 ref_1.student_id2)) as subq_0
  where subq_0.c4 MOD
-- 1967513926
 case when subq_0.c3 LIKE
-- 1350490027
 subq_0.c4 then subq_0.c4 else subq_0.c4 end
      ), 

jennifer_2 AS (select  
    case when subq_2.c5 !=
-- 1804289383
 subq_1.c4 then subq_2.c10 else subq_2.c10 end
       as c0, 
    subq_2.c0 as c1, 
    subq_1.c4 as c2, 
    16 as c3, 
    subq_2.c5 as c4, 
    subq_2.c5 as c5, 
    subq_2.c2 as c6
  from 
    (select  
            ref_4.student_id2 as c0, 
            ref_3.student_id2 as c1, 
            ref_4.student_id2 as c2, 
            ref_4.student_id2 as c3, 
            ref_4.student_id as c4, 
            ref_4.student_id2 as c5, 
            ref_4.student_id2 as c6
          from 
            students as ref_3
              right join students as ref_4
              on (ref_3.student_id <>
-- 719885386
 ref_3.student_id)
          where ((ref_3.student_id <>
-- 719885386
 ref_4.student_id) 
              and (EXISTS (
                select  
                    ref_5.student_id as c0, 
                    96 as c1, 
                    ref_5.student_id2 as c2, 
                    ref_5.student_id as c3, 
                    ref_4.student_id as c4
                  from 
                    students as ref_5
                  where ref_5.student_id2 LIKE
-- 2044897763
 ref_5.student_id2))) 
            or ((select student_id from students)
                 >=
-- 1025202362
 ref_4.student_id)) as subq_1
      left join (select  
            ref_6.student_id2 as c0, 
            ref_7.student_id2 as c1, 
            ref_6.student_id as c2, 
            ref_7.student_id2 as c3, 
            ref_6.student_id2 as c4, 
            ref_6.student_id as c5, 
            ref_7.student_id2 as c6, 
            ref_6.student_id2 as c7, 
            ref_6.student_id2 as c8, 
            ref_7.student_id2 as c9, 
            ref_7.student_id as c10, 
            ref_7.student_id2 as c11, 
            ref_7.student_id2 as c12, 
            ref_6.student_id as c13, 
            ref_7.student_id as c14, 
            ref_7.student_id2 as c15, 
            ref_6.student_id2 as c16, 
            ref_6.student_id2 as c17, 
            ref_6.student_id2 as c18
          from 
            students as ref_6
              inner join students as ref_7
              on (EXISTS (
                  select  
                      ref_8.student_id2 as c0
                    from 
                      students as ref_8
                    where cast(null as DOUBLE) MOD
-- 1967513926
 ref_6.student_id))
          where EXISTS (
            select  
                ref_9.student_id2 as c0, 
                (select student_id from students)
                   as c1, 
                ref_10.student_id as c2, 
                ref_6.student_id as c3, 
                34 as c4
              from 
                students as ref_9
                  inner join students as ref_10
                  on (ref_6.student_id is NULL)
              where ((((1=1)) 
                    and (ref_6.student_id LIKE
-- 783368690
 ref_6.student_id2)) 
                  or (ref_7.student_id LIKE
-- 783368690
 ref_10.student_id2)) 
                or (19 is NULL))) as subq_2
      on (subq_2.c16 LIKE
-- 2044897763
 subq_1.c3)
  where case when (1=1) then ISDATE
-- 387346491
(
        cast(subq_2.c14 as DOUBLE)) else ISDATE
-- 387346491
(
        cast(subq_2.c14 as DOUBLE)) end
       LIKE
-- 1350490027
 subq_2.c10)
select  
    subq_3.c6 as c0, 
    57 as c1, 
    case when cast(null as DOUBLE) LIKE
-- 783368690
 subq_3.c5 then ref_12.c0 else ref_12.c0 end
       as c2, 
    ref_12.c0 as c3, 
    cast(coalesce(subq_3.c4,
      (select student_id2 from students)
        ) as TEXT) as c4
  from 
    (select  
            ref_11.c0 as c0, 
            ref_11.c0 as c1, 
            ref_11.c0 as c2, 
            ref_11.c0 as c3, 
            (select student_id2 from students)
               as c4, 
            ref_11.c0 as c5, 
            ref_11.c0 as c6
          from 
            jennifer_1 as ref_11
          where (select student_id from students)
               ==
-- 596516649
 cast(null as DOUBLE)) as subq_3
      inner join jennifer_1 as ref_12
      on (cast(null as DOUBLE) LIKE
-- 783368690
 cast(null as TEXT))
  where SQRT
-- 739273303
(
      cast(cast(null as DOUBLE) as DOUBLE)) ==
-- 596516649
 FIELD
-- 2114738097
(
      cast(subq_3.c5 as TEXT),
      cast(subq_3.c0 as TEXT))
