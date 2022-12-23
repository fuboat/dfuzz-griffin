WITH 
jennifer_0 AS (select  
    subq_0.c2 as c0, 
    subq_0.c5 as c1, 
    (select student_id2 from students)
       as c2, 
    subq_0.c4 as c3, 
    ROUND
-- 477270681
(
      cast(subq_0.c0 as TEXT),
      cast(subq_0.c3 as TEXT)) as c4, 
    subq_0.c0 as c5, 
    subq_0.c5 as c6, 
    subq_0.c3 as c7
  from 
    (select  
          ref_0.student_id2 as c0, 
          ref_0.student_id as c1, 
          case when EXISTS (
              select  
                  ref_2.student_id2 as c0, 
                  ref_1.student_id2 as c1, 
                  ref_0.student_id2 as c2
                from 
                  students as ref_2
                where (ref_2.student_id2 LIKE
-- 203429128
 ref_2.student_id) 
                  or (((ref_2.student_id =
-- 1669516833
 (select student_id from students)
                          ) 
                      and (ref_1.student_id2 LIKE
-- 203429128
 ref_2.student_id)) 
                    or (ref_2.student_id2 is NULL))) then ref_1.student_id else ref_1.student_id end
             as c2, 
          ref_1.student_id2 as c3, 
          24 as c4, 
          ref_1.student_id2 as c5, 
          ref_1.student_id2 as c6
        from 
          students as ref_0
            inner join students as ref_1
            on (ref_1.student_id =
-- 1669516833
 cast(null as DOUBLE))
        where (EXISTS (
            select  
                ref_3.student_id2 as c0, 
                ref_1.student_id as c1, 
                ref_3.student_id as c2, 
                ref_0.student_id2 as c3, 
                ref_1.student_id as c4
              from 
                students as ref_3
              where ref_3.student_id <>
-- 612991719
 ref_0.student_id)) 
          and (ref_0.student_id !=
-- 1003424864
 ref_0.student_id)) as subq_0
  where ((1<>1)) 
    or (subq_0.c2 =
-- 1669516833
 REGEXP_INSTR
-- 1040713858
(
        cast(subq_0.c2 as DOUBLE),
        cast(cast(null as DOUBLE) as DOUBLE))))
select  
    subq_1.c6 as c0, 
    subq_1.c2 as c1, 
    subq_1.c1 as c2, 
    subq_1.c2 as c3, 
    subq_1.c2 as c4, 
    subq_1.c4 as c5, 
    subq_1.c2 as c6
  from 
    (select  
          ref_4.c3 as c0, 
          ref_4.c6 as c1, 
          ref_4.c3 as c2, 
          ref_4.c4 as c3, 
          ref_4.c5 as c4, 
          ref_4.c4 as c5, 
          case when EXISTS (
              select  
                  ref_5.c3 as c0
                from 
                  jennifer_0 as ref_5
                where ref_4.c0 !=
-- 1003424864
 ref_5.c0) then ref_4.c7 else ref_4.c7 end
             as c6, 
          ref_4.c4 as c7, 
          ref_4.c1 as c8
        from 
          jennifer_0 as ref_4
        where ref_4.c0 LIKE
-- 1318484696
 ref_4.c1) as subq_1
  where subq_1.c8 is NULL
