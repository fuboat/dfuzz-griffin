WITH 
jennifer_0 AS (select  
    22 as c0, 
    subq_1.c0 as c1, 
    subq_1.c0 as c2, 
    subq_1.c2 as c3
  from 
    (select  
          subq_0.c0 as c0, 
          subq_0.c0 as c1, 
          case when EXISTS (
              select  
                  ref_1.student_id2 as c0, 
                  ref_1.student_id as c1, 
                  subq_0.c0 as c2, 
                  subq_0.c0 as c3, 
                  subq_0.c0 as c4, 
                  (select student_id from students)
                     as c5, 
                  subq_0.c0 as c6, 
                  ref_1.student_id as c7
                from 
                  students as ref_1
                where ref_1.student_id LIKE
-- 939597939
 ref_1.student_id) then subq_0.c0 else subq_0.c0 end
             as c2
        from 
          (select  
                ref_0.student_id2 as c0
              from 
                students as ref_0
              where ref_0.student_id <
-- 796529518
 ref_0.student_id) as subq_0
        where (EXISTS (
            select  
                ref_2.student_id2 as c0, 
                subq_0.c0 as c1, 
                subq_0.c0 as c2, 
                subq_0.c0 as c3, 
                ref_3.student_id2 as c4, 
                ref_2.student_id as c5, 
                subq_0.c0 as c6, 
                ref_2.student_id2 as c7, 
                (select student_id from students)
                   as c8, 
                61 as c9, 
                ref_3.student_id2 as c10, 
                ref_2.student_id2 as c11, 
                (select student_id2 from students)
                   as c12, 
                ref_2.student_id as c13, 
                ref_3.student_id2 as c14, 
                ref_3.student_id as c15, 
                ref_3.student_id as c16, 
                ref_2.student_id as c17, 
                ref_2.student_id as c18
              from 
                students as ref_2
                  inner join students as ref_3
                  on (ref_2.student_id = ref_3.student_id )
              where (1=1))) 
          or (cast(null as DOUBLE) LIKE
-- 150568116
 subq_0.c0)) as subq_1
  where case when (1<>1) then case when subq_1.c2 is NULL then cast(null as DOUBLE) else cast(null as DOUBLE) end
         else case when subq_1.c2 is NULL then cast(null as DOUBLE) else cast(null as DOUBLE) end
         end
       >=
-- 1783002463
 case when (cast(null as DOUBLE) LIKE
-- 939597939
 cast(null as DOUBLE)) 
        and (EXISTS (
          select  
              (select student_id from students)
                 as c0, 
              ref_5.student_id as c1, 
              63 as c2, 
              subq_1.c2 as c3, 
              ref_4.student_id as c4, 
              subq_1.c0 as c5, 
              36 as c6, 
              subq_1.c1 as c7, 
              subq_1.c0 as c8, 
              ref_4.student_id as c9
            from 
              students as ref_4
                inner join students as ref_5
                on (ref_5.student_id =
-- 663087662
 ref_4.student_id)
            where ref_4.student_id MOD
-- 666200345
 ref_5.student_id)) then CEIL
-- 1419796394
(
        cast(cast(null as DOUBLE) as DOUBLE)) else CEIL
-- 1419796394
(
        cast(cast(null as DOUBLE) as DOUBLE)) end
      ), 

jennifer_1 AS (select  
    ref_6.student_id2 as c0
  from 
    students as ref_6
  where ref_6.student_id2 LIKE
-- 1928295252
 ref_6.student_id), 

jennifer_2 AS (select  
    SEC_TO_TIME
-- 2105177358
(
      cast(case when subq_2.c0 LIKE
-- 939597939
 subq_2.c0 then subq_2.c0 else subq_2.c0 end
         as DOUBLE)) as c0, 
    subq_2.c0 as c1, 
    subq_2.c0 as c2
  from 
    (select  
          (select student_id from students)
             as c0
        from 
          students as ref_7
        where ref_7.student_id is NULL) as subq_2
  where (subq_2.c0 <
-- 796529518
 subq_2.c0) 
    or ((subq_2.c0 LIKE
-- 150568116
 (select student_id2 from students)
          ) 
      or (EXISTS (
        select  
            subq_2.c0 as c0, 
            ref_8.student_id as c1, 
            subq_2.c0 as c2, 
            99 as c3, 
            subq_2.c0 as c4, 
            ref_8.student_id as c5
          from 
            students as ref_8
          where subq_2.c0 MOD
-- 666200345
 subq_2.c0))))
select  
    ref_9.c0 as c0, 
    ref_10.c3 as c1, 
    ref_9.c0 as c2, 
    ref_10.c2 as c3, 
    ref_9.c0 as c4, 
    ref_10.c3 as c5, 
    ref_9.c0 as c6
  from 
    jennifer_1 as ref_9
      inner join jennifer_0 as ref_10
      on ((1=1))
  where ACOS
-- 1302256187
(
      cast(cast(null as DOUBLE) as DOUBLE)) !=
-- 1699340650
 cast(null as DOUBLE)
