WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1
  from 
    (select  
          case when (EXISTS (
                select  
                    ref_0.student_id as c0, 
                    10 as c1, 
                    ref_1.xxxxxxxx as c2
                  from 
                    students3 as ref_2
                  where (ref_0.student_id >=
-- 1866218295
 ref_0.student_id) 
                    and (ref_2.xxxxxxxx LIKE
-- 120781428
 (select student_id from students)
                        ))) 
              and (ref_0.student_id MOD
-- 547990804
 ref_0.student_id3) then 54 else 54 end
             as c0
        from 
          students as ref_0
            left join students3 as ref_1
            on ((ref_1.xxxxxxxx is NULL) 
                or (ref_0.student_id3 <=
-- 90421335
 ref_0.student_id2))
        where (ref_0.student_id >=
-- 1866218295
 ref_0.student_id3) 
          or (ref_0.student_id is not NULL)) as subq_0
  where ((((44 <>
-- 1285461672
 subq_0.c0) 
          and (subq_0.c0 LIKE
-- 1635542078
 subq_0.c0)) 
        and (EXISTS (
          select  
              ref_3.xxxxxxxx as c0, 
              ref_3.xxxxxxxx as c1, 
              subq_0.c0 as c2, 
              ref_3.xxxxxxxx as c3
            from 
              students3 as ref_3
            where (ref_3.xxxxxxxx is not NULL) 
              and (subq_0.c0 <>
-- 1285461672
 (select student_id from students)
                  )))) 
      or ((subq_0.c0 LIKE
-- 1635542078
 subq_0.c0) 
        and (((1=1)) 
          and ((subq_0.c0 is not NULL) 
            and (EXISTS (
              select  
                  subq_0.c0 as c0, 
                  subq_0.c0 as c1, 
                  ref_4.xxxxxxxx as c2, 
                  (select student_id2 from students)
                     as c3, 
                  ref_4.xxxxxxxx as c4, 
                  subq_0.c0 as c5, 
                  subq_0.c0 as c6, 
                  ref_4.xxxxxxxx as c7, 
                  subq_0.c0 as c8, 
                  subq_0.c0 as c9, 
                  subq_0.c0 as c10, 
                  ref_4.xxxxxxxx as c11, 
                  subq_0.c0 as c12, 
                  ref_4.xxxxxxxx as c13, 
                  ref_4.xxxxxxxx as c14, 
                  subq_0.c0 as c15, 
                  subq_0.c0 as c16
                from 
                  students3 as ref_4
                where subq_0.c0 LIKE
-- 1635542078
 subq_0.c0)))))) 
    and ((EXISTS (
        select  
            ref_5.student_id3 as c0, 
            subq_0.c0 as c1, 
            (select student_id2 from students)
               as c2, 
            ref_5.student_id as c3, 
            ref_6.student_id2 as c4
          from 
            students as ref_5
              inner join students as ref_6
              on (ref_5.student_id2 =
-- 1914603038
 ref_6.student_id3)
          where ref_5.student_id LIKE
-- 1988394535
 cast(null as TEXT))) 
      or (subq_0.c0 LIKE
-- 1988394535
 case when (select xxxxxxxx from students3)
               LIKE
-- 120781428
 subq_0.c0 then cast(null as TEXT) else cast(null as TEXT) end
          ))), 

jennifer_1 AS (select  
    ref_7.xxxxxxxx as c0, 
    ref_7.xxxxxxxx as c1, 
    ref_7.xxxxxxxx as c2, 
    ref_7.xxxxxxxx as c3, 
    ref_7.xxxxxxxx as c4, 
    CHARACTER_LENGTH
-- 866085693
(
      cast((select xxxxxxxx from students3)
         as TEXT)) as c5, 
    SOUNDEX
-- 1744266209
(
      cast(cast(null as TEXT) as TEXT)) as c6, 
    38 as c7, 
    ref_7.xxxxxxxx as c8, 
    ref_7.xxxxxxxx as c9, 
    ref_7.xxxxxxxx as c10, 
    ref_7.xxxxxxxx as c11, 
    ref_7.xxxxxxxx as c12, 
    case when case when (select xxxxxxxx from students3)
               is NULL then (select student_id from students)
             else (select student_id from students)
             end
           <>
-- 1285461672
 (select student_id from students)
           then ref_7.xxxxxxxx else ref_7.xxxxxxxx end
       as c13, 
    ref_7.xxxxxxxx as c14, 
    ref_7.xxxxxxxx as c15, 
    case when (1=1) then ref_7.xxxxxxxx else ref_7.xxxxxxxx end
       as c16
  from 
    students3 as ref_7
  where UNIX_TIMESTAMP
-- 60467191
(
      cast((select student_id from students)
         as INT)) >
-- 104436784
 cast(coalesce((select student_id from students)
        ,
      82) as INT))
select  
    subq_1.c3 as c0, 
    subq_1.c0 as c1, 
    subq_1.c3 as c2, 
    cast(nullif(subq_1.c1,
      (select student_id from students)
        ) as INT) as c3, 
    case when subq_1.c1 LIKE
-- 1635542078
 subq_1.c1 then subq_1.c0 else subq_1.c0 end
       as c4
  from 
    (select  
          ref_12.student_id as c0, 
          ref_8.student_id2 as c1, 
          case when EXISTS (
              select  
                  ref_12.student_id as c0, 
                  ref_12.student_id as c1, 
                  ref_11.student_id as c2, 
                  ref_12.student_id2 as c3, 
                  ref_13.c1 as c4, 
                  ref_13.c1 as c5, 
                  ref_12.student_id as c6, 
                  ref_13.c0 as c7, 
                  ref_13.c1 as c8, 
                  ref_8.student_id2 as c9
                from 
                  jennifer_0 as ref_13
                where (select student_id from students)
                     !=
-- 1414242453
 42) then ref_10.c3 else ref_10.c3 end
             as c2, 
          ref_12.student_id3 as c3
        from 
          students as ref_8
                  left join students as ref_9
                  on ((1<>1))
                inner join jennifer_1 as ref_10
                on ((ref_10.c12 LIKE
-- 1624068506
 ref_10.c11) 
                    and (((ref_8.student_id2 is NULL) 
                        or (ref_10.c12 LIKE
-- 120781428
 29)) 
                      and ((ref_10.c1 LIKE
-- 1624068506
 ref_10.c9) 
                        and (ref_10.c6 LIKE
-- 120781428
 ref_10.c7))))
              right join students as ref_11
              on ((1=1))
            inner join students as ref_12
            on (ref_10.c7 =
-- 1914603038
 ref_8.student_id2)
        where (1=1)) as subq_1
  where subq_1.c0 <=
-- 90421335
 subq_1.c1
