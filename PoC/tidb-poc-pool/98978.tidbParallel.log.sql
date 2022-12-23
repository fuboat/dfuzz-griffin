WITH 
jennifer_0 AS (select  
    subq_0.c7 as c0
  from 
    (select  
              ref_0.student_id as c0, 
              ref_0.student_id3 as c1, 
              ref_0.student_id3 as c2, 
              ref_0.student_id as c3, 
              ref_0.student_id3 as c4, 
              ref_0.student_id as c5, 
              ref_0.student_id as c6, 
              ref_0.student_id2 as c7, 
              ref_0.student_id3 as c8, 
              47 as c9, 
              ref_0.student_id2 as c10, 
              ref_0.student_id3 as c11, 
              ref_0.student_id2 as c12, 
              ref_0.student_id as c13, 
              ref_0.student_id2 as c14, 
              ref_0.student_id as c15, 
              ref_0.student_id2 as c16
            from 
              students as ref_0
            where null !=
-- 1957747793
 ref_0.student_id2) as subq_0
        right join students as ref_1
        on ((select xxxxxxxx from students3)
               >=
-- 1415505363
 (select xxxxxxxx from students3)
              )
      right join (select  
            ref_2.student_id3 as c0
          from 
            students as ref_2
          where (null LIKE
-- 1780172261
 null) 
            or (null =
-- 1070575321
 null)) as subq_1
      on ((select ttt from students3)
             >=
-- 255789528
 subq_0.c8)
  where subq_0.c15 AND
-- 816504794
 case when coalesce(null,
          coalesce((select ttt from students3)
              ,
            null)) >=
-- 1277849958
 (select xxxxxxxx from students3)
           then coalesce(null,
        (select xxxxxxxx from students3)
          ) else coalesce(null,
        (select xxxxxxxx from students3)
          ) end
      ), 

jennifer_1 AS (select  
    subq_2.c3 as c0, 
    subq_2.c2 as c1, 
    subq_2.c0 as c2, 
    AES_DECRYPT
-- 1289547084
(
      subq_2.c0,
      subq_2.c2) as c3, 
    case when subq_2.c4 XOR
-- 1026413173
 subq_2.c4 then 68 else 68 end
       as c4, 
    subq_2.c3 as c5, 
    (select ttt from students3)
       as c6
  from 
    (select  
          ref_3.ttt as c0, 
          ref_3.ttt as c1, 
          (select student_id4 from students3)
             as c2, 
          ref_3.xxxxxxxx as c3, 
          ref_3.xxxxxxxx as c4
        from 
          students3 as ref_3
        where (1<>1)) as subq_2
  where subq_2.c4 >
-- 452867621
 subq_2.c0), 

jennifer_2 AS (select  
    ref_4.student_id as c0
  from 
    students as ref_4
  where ref_4.student_id3 is not NULL), 

jennifer_3 AS (select  
    coalesce(ref_5.student_id3,
      (select student_id from students)
        ) as c0, 
    COALESCE
-- 1835342733
(
      ref_5.student_id2) as c1, 
    ref_5.student_id3 as c2, 
    ref_5.student_id as c3, 
    ref_5.student_id2 as c4
  from 
    students as ref_5
  where (1<>1)), 

jennifer_4 AS (select  
    ref_6.student_id3 as c0, 
    (select student_id3 from students)
       as c1
  from 
    students as ref_6
  where case when (ref_6.student_id MOD
-- 2016764524
 coalesce(null,
            (select ttt from students3)
              )) 
        and (((select ttt from students3)
               MOD
-- 847228023
 null) 
          or ((EXISTS (
              select  
                  ref_6.student_id3 as c0, 
                  ref_6.student_id as c1, 
                  ref_6.student_id3 as c2
                from 
                  students as ref_7
                where (select ttt from students3)
                     *
-- 378409503
 null)) 
            and (ref_6.student_id ||
-- 639806732
 (select xxxxxxxx from students3)
                ))) then POW
-- 1008057661
(
        null,
        ref_6.student_id3) else POW
-- 1008057661
(
        null,
        ref_6.student_id3) end
       *
-- 200747796
 coalesce((select xxxxxxxx from students3)
        ,
      case when (null LIKE
-- 1433102829
 (select ttt from students3)
              ) 
          or (null |
-- 606199759
 null) then null else null end
        ))
select  
    subq_4.c8 as c0, 
    ref_10.c0 as c1, 
    subq_4.c9 as c2
  from 
    (select  
              ref_9.c2 as c0
            from 
              jennifer_1 as ref_8
                left join jennifer_1 as ref_9
                on (ref_9.c2 *
-- 200747796
 ref_8.c0)
            where ((1<>1)) 
              and (ref_9.c2 MOD
-- 847228023
 ref_9.c2)) as subq_3
        left join jennifer_0 as ref_10
        on ((subq_3.c0 &
-- 939819582
 subq_3.c0) 
            and ((subq_3.c0 LIKE
-- 328298285
 null) 
              and ((null %
-- 1100661313
 (select xxxxxxxx from students3)
                    ) 
                and (null OR
-- 1232056856
 subq_3.c0))))
      left join (select  
            ref_11.c0 as c0, 
            ref_11.c0 as c1, 
            21 as c2, 
            ref_12.student_id4 as c3, 
            ref_12.student_id4 as c4, 
            ref_11.c0 as c5, 
            ref_12.student_id4 as c6, 
            49 as c7, 
            ref_12.xxxxxxxx as c8, 
            ref_12.ttt as c9
          from 
            jennifer_2 as ref_11
              right join students3 as ref_12
              on (ref_12.ttt >
-- 524688209
 ref_11.c0)
          where ref_12.ttt =
-- 1797073940
 ref_12.xxxxxxxx) as subq_4
      on (subq_4.c8 >=
-- 767066249
 ref_10.c0)
  where VALUES
-- 395738724
(
      subq_4.c4) *
-- 1231192379
 subq_4.c2
