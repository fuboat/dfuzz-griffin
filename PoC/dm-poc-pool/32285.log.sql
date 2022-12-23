WITH 
jennifer_0 AS (select  
    subq_0.c4 as c0, 
    subq_0.c2 as c1, 
    case when INSTR
-- 872779705
(
          cast(subq_0.c2 as TEXT),
          cast(case when EXISTS (
              select  
                  subq_0.c3 as c0, 
                  ref_5.student_id2 as c1, 
                  subq_0.c2 as c2, 
                  subq_0.c1 as c3
                from 
                  students as ref_5
                where ref_5.student_id2 !=
-- 2067527535
 ref_5.student_id) then (select student_id from students)
               else (select student_id from students)
               end
             as INT)) <>
-- 2004058025
 cast(nullif(case when 63 LIKE
-- 738012627
 99 then 80 else 80 end
            ,
          case when 23 <
-- 1533915982
 29 then (select student_id from students)
               else (select student_id from students)
               end
            ) as INT) then subq_0.c4 else subq_0.c4 end
       as c2, 
    subq_0.c1 as c3, 
    56 as c4
  from 
    (select  
          ref_0.xxxxxxxx as c0, 
          ref_0.xxxxxxxx as c1, 
          ref_0.xxxxxxxx as c2, 
          case when EXISTS (
              select  
                  ref_1.xxxxxxxx as c0, 
                  ref_0.xxxxxxxx as c1, 
                  ref_0.xxxxxxxx as c2
                from 
                  students3 as ref_1
                where ((EXISTS (
                      select  
                          ref_0.xxxxxxxx as c0, 
                          ref_1.xxxxxxxx as c1, 
                          ref_2.student_id as c2
                        from 
                          students as ref_2
                        where EXISTS (
                          select  
                              ref_2.student_id as c0, 
                              ref_2.student_id as c1, 
                              ref_2.student_id2 as c2, 
                              ref_0.xxxxxxxx as c3, 
                              ref_0.xxxxxxxx as c4, 
                              ref_3.xxxxxxxx as c5, 
                              ref_1.xxxxxxxx as c6, 
                              ref_3.xxxxxxxx as c7, 
                              ref_3.xxxxxxxx as c8, 
                              ref_1.xxxxxxxx as c9
                            from 
                              students3 as ref_3
                            where (1<>1)))) 
                    and (((1<>1)) 
                      and (((1<>1)) 
                        and (EXISTS (
                          select  
                              ref_0.xxxxxxxx as c0, 
                              70 as c1, 
                              ref_1.xxxxxxxx as c2, 
                              ref_1.xxxxxxxx as c3, 
                              ref_0.xxxxxxxx as c4, 
                              ref_1.xxxxxxxx as c5
                            from 
                              students as ref_4
                            where ref_4.student_id LIKE
-- 1378516021
 cast(null as TEXT)))))) 
                  or ((ref_0.xxxxxxxx is not NULL) 
                    or (20 !=
-- 2067527535
 34))) then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
             as c3, 
          ref_0.xxxxxxxx as c4
        from 
          students3 as ref_0
        where (select student_id from students)
             >=
-- 2008701130
 (select student_id from students)
            ) as subq_0
  where cast(coalesce(case when (select student_id from students)
             <
-- 1533915982
 8 then cast(coalesce(case when EXISTS (
              select  
                  ref_8.xxxxxxxx as c0, 
                  ref_8.xxxxxxxx as c1, 
                  subq_0.c0 as c2, 
                  37 as c3, 
                  subq_0.c4 as c4, 
                  subq_0.c1 as c5, 
                  subq_0.c0 as c6, 
                  6 as c7, 
                  ref_8.xxxxxxxx as c8, 
                  subq_0.c2 as c9, 
                  ref_8.xxxxxxxx as c10, 
                  subq_0.c1 as c11, 
                  48 as c12, 
                  (select student_id2 from students)
                     as c13, 
                  subq_0.c3 as c14, 
                  ref_8.xxxxxxxx as c15, 
                  subq_0.c4 as c16, 
                  subq_0.c1 as c17
                from 
                  students3 as ref_8
                where (subq_0.c4 is not NULL) 
                  and (((select student_id from students)
                         <=
-- 1250698524
 28) 
                    or (subq_0.c2 is not NULL))) then 11 else 11 end
            ,
          (select student_id from students)
            ) as INT) else cast(coalesce(case when EXISTS (
              select  
                  ref_8.xxxxxxxx as c0, 
                  ref_8.xxxxxxxx as c1, 
                  subq_0.c0 as c2, 
                  37 as c3, 
                  subq_0.c4 as c4, 
                  subq_0.c1 as c5, 
                  subq_0.c0 as c6, 
                  6 as c7, 
                  ref_8.xxxxxxxx as c8, 
                  subq_0.c2 as c9, 
                  ref_8.xxxxxxxx as c10, 
                  subq_0.c1 as c11, 
                  48 as c12, 
                  (select student_id2 from students)
                     as c13, 
                  subq_0.c3 as c14, 
                  ref_8.xxxxxxxx as c15, 
                  subq_0.c4 as c16, 
                  subq_0.c1 as c17
                from 
                  students3 as ref_8
                where (subq_0.c4 is not NULL) 
                  and (((select student_id from students)
                         <=
-- 1250698524
 28) 
                    or (subq_0.c2 is not NULL))) then 11 else 11 end
            ,
          (select student_id from students)
            ) as INT) end
        ,
      LOG10
-- 98666793
(
        cast(cast(coalesce(32,
          84) as INT) as INT))) as INT) LIKE
-- 1378516021
 subq_0.c4), 

jennifer_1 AS (select  
    (select xxxxxxxx from students3)
       as c0
  from 
    students as ref_9
  where 78 LIKE
-- 1378516021
 cast(nullif(case when (((ref_9.student_id3 is not NULL) 
              or ((((1<>1)) 
                  or (ref_9.student_id2 MOD
-- 1075315331
 ref_9.student_id2)) 
                and (EXISTS (
                  select  
                      (select student_id3 from students)
                         as c0, 
                      ref_10.xxxxxxxx as c1, 
                      ref_9.student_id2 as c2, 
                      ref_9.student_id as c3
                    from 
                      students3 as ref_10
                    where (ref_9.student_id MOD
-- 1075315331
 ref_9.student_id3) 
                      and (ref_9.student_id2 >=
-- 2008701130
 ref_9.student_id))))) 
            and (ref_9.student_id >
-- 833205535
 ref_9.student_id2)) 
          and ((1<>1)) then REGEXP_SUBSTR
-- 1362332345
(
          cast(ref_9.student_id2 as INT),
          cast(ref_9.student_id3 as INT)) else REGEXP_SUBSTR
-- 1362332345
(
          cast(ref_9.student_id2 as INT),
          cast(ref_9.student_id3 as INT)) end
        ,
      RTRIM
-- 1500005884
(
        cast(cast(coalesce(93,
          ref_9.student_id2) as INT) as INT),
        cast(ref_9.student_id3 as INT))) as TEXT))
select  
    subq_1.c1 as c0
  from 
    students3 as ref_11
      inner join (select  
              ref_14.c0 as c0, 
              ref_14.c0 as c1, 
              ref_13.c2 as c2
            from 
              jennifer_1 as ref_12
                  right join jennifer_0 as ref_13
                  on (ref_13.c1 is NULL)
                left join jennifer_1 as ref_14
                on (EXISTS (
                    select  
                        ref_14.c0 as c0, 
                        ref_13.c3 as c1, 
                        ref_13.c1 as c2, 
                        ref_14.c0 as c3, 
                        (select xxxxxxxx from students3)
                           as c4, 
                        ref_12.c0 as c5
                      from 
                        jennifer_1 as ref_15
                      where (ref_13.c4 LIKE
-- 1378516021
 ref_13.c0) 
                        and (ref_15.c0 LIKE
-- 1841989042
 ref_13.c0)))
            where ref_13.c0 LIKE
-- 1841989042
 ref_13.c1) as subq_1
        right join students as ref_16
        on (ref_16.student_id MOD
-- 1075315331
 ref_16.student_id2)
      on (EXISTS (
          select  
              subq_1.c0 as c0, 
              ref_17.student_id2 as c1, 
              ref_11.xxxxxxxx as c2
            from 
              students as ref_17
            where (ref_16.student_id2 is NULL) 
              and ((1=1))))
  where subq_1.c2 LIKE
-- 179389412
 ref_16.student_id
