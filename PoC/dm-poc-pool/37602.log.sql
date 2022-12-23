WITH 
jennifer_0 AS (select  
    subq_1.c2 as c0, 
    subq_1.c0 as c1, 
    subq_0.c4 as c2, 
    subq_1.c2 as c3, 
    subq_1.c3 as c4, 
    RADIANS
-- 307652890
(
      cast(case when (((subq_0.c7 >=
-- 2118666133
 subq_1.c0) 
              or ((1<>1))) 
            or (EXISTS (
              select  
                  ref_4.student_id as c0
                from 
                  students as ref_4
                where (1<>1)))) 
          or (EXISTS (
            select  
                ref_5.student_id2 as c0
              from 
                students as ref_5
              where subq_1.c3 LIKE
-- 1455512935
 ref_5.student_id2)) then subq_1.c0 else subq_1.c0 end
         as DOUBLE)) as c5, 
    subq_0.c1 as c6
  from 
    (select  
            ref_0.student_id as c0, 
            ref_0.student_id2 as c1, 
            ref_0.student_id2 as c2, 
            ref_0.student_id as c3, 
            ref_0.student_id2 as c4, 
            (select student_id2 from students)
               as c5, 
            ref_0.student_id2 as c6, 
            ref_1.student_id as c7, 
            39 as c8
          from 
            students as ref_0
              inner join students as ref_1
              on ((1=1))
          where ref_0.student_id2 LIKE
-- 888319401
 ref_1.student_id) as subq_0
      inner join (select  
            ref_3.student_id as c0, 
            ref_3.student_id2 as c1, 
            ref_2.student_id as c2, 
            ref_2.student_id2 as c3
          from 
            students as ref_2
              left join students as ref_3
              on (ref_3.student_id >=
-- 2118666133
 cast(null as DOUBLE))
          where (ref_3.student_id2 is NULL) 
            and ((select student_id from students)
                 <>
-- 153354246
 ref_3.student_id)) as subq_1
      on (subq_0.c7 !=
-- 1871867786
 subq_1.c0)
  where DEGREES
-- 1006008464
(
      cast(subq_0.c7 as DOUBLE)) ==
-- 866423704
 subq_1.c2), 

jennifer_1 AS (select  
    (select student_id2 from students)
       as c0, 
    (select student_id from students)
       as c1, 
    63 as c2, 
    subq_2.c0 as c3
  from 
    (select  
          ref_6.student_id as c0, 
          ref_6.student_id2 as c1, 
          ref_6.student_id2 as c2, 
          case when EXISTS (
              select  
                  ref_6.student_id2 as c0, 
                  ref_6.student_id2 as c1, 
                  ref_6.student_id as c2
                from 
                  students as ref_7
                where ref_7.student_id2 LIKE
-- 1455512935
 ref_6.student_id2) then (select student_id from students)
               else (select student_id from students)
               end
             as c3, 
          ref_6.student_id as c4, 
          ref_6.student_id2 as c5
        from 
          students as ref_6
        where ref_6.student_id >
-- 1407963890
 ref_6.student_id) as subq_2
  where (subq_2.c3 MOD
-- 247117849
 cast(coalesce(subq_2.c3,
        subq_2.c0) as DOUBLE)) 
    or (SUBSTRING
-- 1660532797
(
        cast(subq_2.c3 as DOUBLE)) is not NULL))
select  
    subq_3.c2 as c0, 
    subq_3.c1 as c1, 
    LEAST
-- 1816591375
(
      cast(case when (select student_id2 from students)
             LIKE
-- 1455512935
 (select student_id2 from students)
             then (select student_id2 from students)
           else (select student_id2 from students)
           end
         as TEXT),
      cast(subq_3.c0 as DOUBLE)) as c2, 
    subq_3.c1 as c3
  from 
    (select  
          ref_9.c1 as c0, 
          ref_8.c3 as c1, 
          21 as c2
        from 
          jennifer_1 as ref_8
            left join jennifer_0 as ref_9
            on (EXISTS (
                select  
                    ref_10.c0 as c0, 
                    ref_8.c1 as c1, 
                    ref_10.c0 as c2, 
                    ref_9.c2 as c3, 
                    ref_9.c4 as c4, 
                    ref_9.c4 as c5
                  from 
                    jennifer_1 as ref_10
                  where ref_9.c0 MOD
-- 247117849
 (select student_id from students)
                      ))
        where (ref_8.c0 is not NULL) 
          and (ref_9.c3 MOD
-- 247117849
 cast(null as DOUBLE))) as subq_3
  where cast(null as DOUBLE) !=
-- 1871867786
 subq_3.c1
