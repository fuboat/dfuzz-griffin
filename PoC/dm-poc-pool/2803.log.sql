WITH 
jennifer_0 AS (select  
    subq_0.c5 as c0, 
    66 as c1, 
    79 as c2
  from 
    (select  
          ref_1.student_id2 as c0, 
          (select student_id from students)
             as c1, 
          ref_1.student_id as c2, 
          (select student_id from students)
             as c3, 
          ref_0.student_id as c4, 
          ref_1.student_id as c5, 
          ref_1.student_id as c6, 
          ref_0.student_id2 as c7, 
          ref_1.student_id2 as c8, 
          case when EXISTS (
              select  
                  ref_1.student_id2 as c0, 
                  (select student_id from students)
                     as c1, 
                  ref_1.student_id2 as c2
                from 
                  students as ref_2
                where (select student_id2 from students)
                     LIKE
-- 498709779
 (select student_id from students)
                    ) then ref_1.student_id2 else ref_1.student_id2 end
             as c9, 
          ref_0.student_id as c10, 
          ref_0.student_id2 as c11, 
          ref_1.student_id2 as c12, 
          33 as c13
        from 
          students as ref_0
            right join students as ref_1
            on (ref_1.student_id >
-- 2142925632
 ref_0.student_id)
        where ref_1.student_id MOD
-- 1292447055
 ref_1.student_id) as subq_0
  where (subq_0.c6 =
-- 1933305580
 subq_0.c5) 
    and ((subq_0.c9 is NULL) 
      or (((EXISTS (
            select  
                ref_3.student_id as c0, 
                subq_0.c6 as c1, 
                ref_3.student_id as c2, 
                ref_3.student_id as c3, 
                ref_3.student_id as c4, 
                (select student_id from students)
                   as c5, 
                ref_3.student_id as c6, 
                subq_0.c4 as c7, 
                subq_0.c6 as c8, 
                ref_3.student_id2 as c9, 
                subq_0.c9 as c10, 
                ref_3.student_id2 as c11, 
                subq_0.c5 as c12, 
                subq_0.c9 as c13, 
                subq_0.c1 as c14, 
                subq_0.c8 as c15
              from 
                students as ref_3
              where ((1=1)) 
                and (subq_0.c4 <>
-- 970964596
 cast(null as DOUBLE)))) 
          or (subq_0.c1 =
-- 1933305580
 (select student_id from students)
              )) 
        and (subq_0.c6 LIKE
-- 2117690129
 (select student_id from students)
            ))))
select  
    case when (EXISTS (
          select  
              ref_6.c0 as c0, 
              subq_1.c0 as c1, 
              ref_6.c1 as c2, 
              subq_1.c0 as c3, 
              subq_1.c0 as c4, 
              subq_1.c0 as c5, 
              subq_1.c0 as c6, 
              (select student_id2 from students)
                 as c7, 
              (select student_id from students)
                 as c8, 
              subq_1.c0 as c9, 
              ref_6.c2 as c10, 
              ref_6.c1 as c11
            from 
              jennifer_0 as ref_6
            where EXISTS (
              select  
                  ref_7.student_id as c0, 
                  ref_6.c1 as c1
                from 
                  students as ref_7
                where (ref_6.c0 <=
-- 1319254618
 ref_6.c0) 
                  and (ref_7.student_id =
-- 1933305580
 ref_7.student_id)))) 
        or (cast(nullif((select student_id from students)
              ,
            cast(null as DOUBLE)) as DOUBLE) LIKE
-- 2117690129
 case when (1=1) then (select student_id from students)
               else (select student_id from students)
               end
            ) then 43 else 43 end
       as c0, 
    subq_1.c0 as c1, 
    subq_1.c0 as c2
  from 
    (select  
          ref_4.c2 as c0
        from 
          jennifer_0 as ref_4
            right join students as ref_5
            on (ref_4.c2 is not NULL)
        where ref_5.student_id is not NULL) as subq_1
  where cast(null as DOUBLE) <>
-- 970964596
 case when RPAD
-- 317377203
(
          cast(cast(null as TEXT) as TEXT),
          cast(cast(null as DOUBLE) as DOUBLE)) ==
-- 861271287
 case when (select student_id from students)
               MOD
-- 1292447055
 cast(null as DOUBLE) then REGEXP_LIKE
-- 952052455
(
            cast((select student_id2 from students)
               as TEXT),
            cast((select student_id2 from students)
               as TEXT)) else REGEXP_LIKE
-- 952052455
(
            cast((select student_id2 from students)
               as TEXT),
            cast((select student_id2 from students)
               as TEXT)) end
           then ROUND
-- 419922409
(
        cast(case when cast(null as DOUBLE) LIKE
-- 510507173
 cast(null as TEXT) then cast(coalesce(cast(null as TEXT),
            (select student_id2 from students)
              ) as TEXT) else cast(coalesce(cast(null as TEXT),
            (select student_id2 from students)
              ) as TEXT) end
           as TEXT)) else ROUND
-- 419922409
(
        cast(case when cast(null as DOUBLE) LIKE
-- 510507173
 cast(null as TEXT) then cast(coalesce(cast(null as TEXT),
            (select student_id2 from students)
              ) as TEXT) else cast(coalesce(cast(null as TEXT),
            (select student_id2 from students)
              ) as TEXT) end
           as TEXT)) end
      
