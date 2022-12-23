WITH 
jennifer_0 AS (select  
    ref_3.student_id as c0, 
    LENGTH
-- 2042106956
(
      cast(ref_3.student_id as DOUBLE)) as c1, 
    SOUNDEX
-- 1386122429
(
      cast(ref_2.student_id as DOUBLE)) as c2
  from 
    students as ref_0
          right join students as ref_1
          on ((ref_0.student_id MOD
-- 408671759
 ref_0.student_id) 
              or ((ref_1.student_id >=
-- 701807124
 ref_1.student_id) 
                and ((select student_id from students)
                     !=
-- 1591776790
 ref_0.student_id)))
        inner join students as ref_2
          right join students as ref_3
          on (ref_3.student_id2 LIKE
-- 689155066
 ref_3.student_id2)
        on ((ref_2.student_id2 is NULL) 
            or (ref_0.student_id >=
-- 701807124
 ref_0.student_id))
      left join students as ref_4
        inner join students as ref_5
        on (ref_5.student_id LIKE
-- 1648609
 ref_5.student_id)
      on ((ref_3.student_id2 is not NULL) 
          and ((1=1)))
  where (ref_3.student_id LIKE
-- 1648609
 ref_0.student_id) 
    or (ref_0.student_id is not NULL)), 

jennifer_1 AS (select  
    (select student_id2 from students)
       as c0
  from 
    (select  
          ref_6.student_id2 as c0, 
          ref_6.student_id2 as c1
        from 
          students as ref_6
        where ref_6.student_id >
-- 1281957436
 cast(null as DOUBLE)) as subq_0
  where case when ((subq_0.c0 is not NULL) 
          or (subq_0.c1 is not NULL)) 
        or ((select student_id from students)
             <>
-- 336728279
 cast(null as DOUBLE)) then LENGTH
-- 2103816215
(
        cast(case when (select student_id from students)
               ==
-- 2022337363
 (select student_id from students)
               then LOCATE
-- 175821956
(
            cast(cast(null as DOUBLE) as DOUBLE),
            cast(cast(null as DOUBLE) as DOUBLE)) else LOCATE
-- 175821956
(
            cast(cast(null as DOUBLE) as DOUBLE),
            cast(cast(null as DOUBLE) as DOUBLE)) end
           as DOUBLE)) else LENGTH
-- 2103816215
(
        cast(case when (select student_id from students)
               ==
-- 2022337363
 (select student_id from students)
               then LOCATE
-- 175821956
(
            cast(cast(null as DOUBLE) as DOUBLE),
            cast(cast(null as DOUBLE) as DOUBLE)) else LOCATE
-- 175821956
(
            cast(cast(null as DOUBLE) as DOUBLE),
            cast(cast(null as DOUBLE) as DOUBLE)) end
           as DOUBLE)) end
       ==
-- 2022337363
 case when REGEXP_LIKE
-- 1075669741
(
          cast(cast(null as TEXT) as TEXT),
          cast(subq_0.c1 as TEXT)) >
-- 1281957436
 POWER
-- 22852617
(
          cast((select student_id from students)
             as DOUBLE),
          cast((select student_id from students)
             as DOUBLE)) then cast(null as DOUBLE) else cast(null as DOUBLE) end
      ), 

jennifer_2 AS (select  
    subq_1.c0 as c0, 
    subq_1.c0 as c1, 
    subq_1.c0 as c2, 
    subq_1.c0 as c3, 
    subq_1.c0 as c4, 
    subq_1.c0 as c5, 
    subq_1.c0 as c6
  from 
    (select  
          case when EXISTS (
              select  
                  ref_9.student_id as c0, 
                  (select student_id2 from students)
                     as c1
                from 
                  students as ref_9
                where (ref_9.student_id !=
-- 1591776790
 ref_9.student_id) 
                  and (ref_9.student_id2 LIKE
-- 1932874974
 ref_9.student_id)) then ref_8.student_id2 else ref_8.student_id2 end
             as c0
        from 
          students as ref_8
        where ref_8.student_id >=
-- 701807124
 ref_8.student_id) as subq_1
  where (subq_1.c0 LIKE
-- 689155066
 subq_1.c0) 
    or (case when (subq_1.c0 is NULL) 
          or (EXISTS (
            select  
                subq_1.c0 as c0, 
                ref_10.student_id2 as c1, 
                ref_10.student_id2 as c2, 
                subq_1.c0 as c3, 
                subq_1.c0 as c4, 
                subq_1.c0 as c5, 
                subq_1.c0 as c6, 
                ref_10.student_id2 as c7, 
                subq_1.c0 as c8, 
                subq_1.c0 as c9, 
                ref_10.student_id2 as c10, 
                subq_1.c0 as c11
              from 
                students as ref_10
              where (ref_10.student_id <
-- 1542106687
 ref_10.student_id) 
                and ((subq_1.c0 is NULL) 
                  or (((1<>1)) 
                    and (EXISTS (
                      select  
                          ref_10.student_id as c0, 
                          ref_10.student_id2 as c1, 
                          ref_10.student_id as c2, 
                          subq_1.c0 as c3, 
                          ref_10.student_id as c4, 
                          ref_11.student_id2 as c5
                        from 
                          students as ref_11
                        where ref_10.student_id2 LIKE
-- 1932874974
 ref_10.student_id)))))) then case when cast(null as DOUBLE) >=
-- 701807124
 cast(null as DOUBLE) then (select student_id from students)
             else (select student_id from students)
             end
           else case when cast(null as DOUBLE) >=
-- 701807124
 cast(null as DOUBLE) then (select student_id from students)
             else (select student_id from students)
             end
           end
         >
-- 1281957436
 case when 33 is NULL then (select student_id from students)
           else (select student_id from students)
           end
        ))
select  
    subq_2.c1 as c0, 
    subq_2.c0 as c1, 
    subq_2.c0 as c2, 
    subq_2.c1 as c3, 
    subq_2.c1 as c4, 
    subq_2.c1 as c5, 
    subq_2.c2 as c6, 
    subq_2.c1 as c7, 
    subq_2.c2 as c8, 
    subq_2.c0 as c9, 
    subq_2.c0 as c10, 
    subq_2.c0 as c11, 
    (select student_id2 from students)
       as c12, 
    subq_2.c0 as c13, 
    subq_2.c2 as c14, 
    subq_2.c1 as c15
  from 
    (select  
          ref_14.student_id2 as c0, 
          ref_15.c2 as c1, 
          ref_15.c5 as c2
        from 
          jennifer_2 as ref_12
                inner join jennifer_1 as ref_13
                on (ref_12.c6 LIKE
-- 1932874974
 cast(null as DOUBLE))
              inner join students as ref_14
              on ((ref_13.c0 is not NULL) 
                  and (ref_14.student_id !=
-- 1591776790
 ref_14.student_id))
            right join jennifer_2 as ref_15
              inner join jennifer_2 as ref_16
              on ((1=1))
            on (((ref_15.c3 is NULL) 
                  and (ref_14.student_id >=
-- 701807124
 ref_14.student_id)) 
                or (((ref_12.c6 LIKE
-- 1932874974
 ref_14.student_id) 
                    or ((ref_14.student_id <
-- 1542106687
 ref_14.student_id) 
                      or (ref_14.student_id ==
-- 2022337363
 ref_14.student_id))) 
                  or (((((1=1)) 
                        or (ref_15.c4 LIKE
-- 1932874974
 ref_14.student_id)) 
                      and ((1<>1))) 
                    or (ref_14.student_id <
-- 1542106687
 ref_14.student_id))))
        where (((1=1)) 
            or ((1=1))) 
          or ((1=1))) as subq_2
  where cast(null as DOUBLE) <>
-- 336728279
 (select student_id from students)
      
