WITH 
jennifer_0 AS (select  
    subq_0.c2 as c0, 
    subq_0.c2 as c1, 
    case when null <
-- 1504569917
 DATEDIFF
-- 107939561
(
          subq_0.c0,
          subq_0.c2) then subq_0.c2 else subq_0.c2 end
       as c2, 
    subq_0.c2 as c3
  from 
    (select  
          ref_2.student_id as c0, 
          ref_2.student_id2 as c1, 
          ref_2.student_id3 as c2
        from 
          students3 as ref_0
            inner join students3 as ref_1
              left join students as ref_2
              on ((select ttt from students3)
                     >
-- 1566288819
 ref_1.xxxxxxxx)
            on ((ref_0.xxxxxxxx ||
-- 124666328
 null) 
                or ((select xxxxxxxx from students3)
                     is NULL))
        where (ref_0.ttt /
-- 971899228
 ref_0.student_id4) 
          or (ref_0.xxxxxxxx %
-- 1632621729
 ref_1.xxxxxxxx)) as subq_0
  where ((subq_0.c2 <>
-- 349517445
 SECOND
-- 309572886
(
          48)) 
      and (subq_0.c1 =
-- 231602422
 null)) 
    or ((case when subq_0.c0 is not NULL then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           =
-- 1046741222
 null) 
      and (null >=
-- 1775473788
 nullif(subq_0.c0,
          subq_0.c1)))), 

jennifer_1 AS (select  
    subq_1.c0 as c0, 
    subq_1.c0 as c1, 
    ref_3.ttt as c2, 
    (select xxxxxxxx from students3)
       as c3, 
    subq_1.c0 as c4, 
    TIMEDIFF
-- 1233983202
(
      ref_3.ttt,
      nullif(case when (select xxxxxxxx from students3)
               %
-- 1632621729
 ref_3.xxxxxxxx then ref_3.xxxxxxxx else ref_3.xxxxxxxx end
          ,
        ref_3.xxxxxxxx)) as c5, 
    ref_3.xxxxxxxx as c6, 
    ref_3.student_id4 as c7, 
    ref_3.xxxxxxxx as c8, 
    40 as c9, 
    ref_3.ttt as c10, 
    ref_3.ttt as c11, 
    subq_1.c0 as c12, 
    case when EXISTS (
        select  
            ref_3.xxxxxxxx as c0
          from 
            students3 as ref_5
          where (ref_3.ttt XOR
-- 478034945
 null) 
            and ((ref_5.ttt is not NULL) 
              or ((1<>1)))) then subq_1.c0 else subq_1.c0 end
       as c13, 
    NOT
-- 2105342203
(
      ref_3.ttt) as c14, 
    ref_3.ttt as c15
  from 
    students3 as ref_3
      inner join (select  
            ref_4.student_id2 as c0
          from 
            students as ref_4
          where null <>
-- 2025187190
 null) as subq_1
      on (null =
-- 382697713
 ref_3.ttt)
  where (EXISTS (
      select  
          case when ref_3.xxxxxxxx >=
-- 1775473788
 ref_6.student_id then subq_1.c0 else subq_1.c0 end
             as c0, 
          subq_1.c0 as c1
        from 
          students as ref_6
        where (1<>1))) 
    or (coalesce(ref_3.ttt,
        ref_3.ttt) =
-- 382697713
 ceiling
-- 195986667
(
        ref_3.xxxxxxxx))), 

jennifer_2 AS (select  
    subq_2.c5 as c0, 
    nullif(subq_2.c0,
      subq_2.c7) as c1, 
    subq_2.c4 as c2, 
    subq_2.c6 as c3, 
    subq_2.c1 as c4, 
    case when subq_2.c3 <>
-- 1953443376
 coalesce(subq_2.c5,
          subq_2.c7) then case when subq_2.c6 %
-- 1131176229
 39 then subq_2.c2 else subq_2.c2 end
         else case when subq_2.c6 %
-- 1131176229
 39 then subq_2.c2 else subq_2.c2 end
         end
       as c5, 
    subq_2.c3 as c6, 
    subq_2.c5 as c7, 
    case when EXISTS (
        select  
            subq_2.c7 as c0, 
            ref_9.student_id2 as c1
          from 
            students as ref_9
          where subq_2.c4 &
-- 1975960378
 (select xxxxxxxx from students3)
              ) then subq_2.c5 else subq_2.c5 end
       as c8, 
    subq_2.c7 as c9, 
    subq_2.c1 as c10, 
    coalesce(subq_2.c1,
      subq_2.c1) as c11, 
    subq_2.c3 as c12, 
    subq_2.c5 as c13, 
    (select student_id2 from students)
       as c14, 
    subq_2.c5 as c15, 
    case when subq_2.c6 >
-- 1566288819
 subq_2.c2 then subq_2.c7 else subq_2.c7 end
       as c16, 
    (select student_id from students)
       as c17, 
    subq_2.c1 as c18
  from 
    (select  
          case when EXISTS (
              select  
                  ref_7.ttt as c0, 
                  ref_7.ttt as c1
                from 
                  students3 as ref_8
                where ref_7.xxxxxxxx |
-- 1215828993
 ref_8.xxxxxxxx) then ref_7.student_id4 else ref_7.student_id4 end
             as c0, 
          36 as c1, 
          ref_7.xxxxxxxx as c2, 
          ref_7.student_id4 as c3, 
          ref_7.xxxxxxxx as c4, 
          ref_7.student_id4 as c5, 
          ref_7.ttt as c6, 
          (select student_id4 from students3)
             as c7
        from 
          students3 as ref_7
        where (select xxxxxxxx from students3)
             >
-- 2118421993
 ref_7.ttt) as subq_2
  where subq_2.c7 >=
-- 501772890
 subq_2.c4)
select  
    subq_3.c0 as c0, 
    subq_3.c1 as c1, 
    subq_3.c1 as c2, 
    subq_3.c0 as c3, 
    subq_3.c0 as c4, 
    subq_3.c1 as c5
  from 
    (select  
          ref_11.xxxxxxxx as c0, 
          ref_10.c0 as c1
        from 
          jennifer_0 as ref_10
            right join students3 as ref_11
            on (ref_10.c2 is NULL)
        where ref_11.ttt !=
-- 1804289383
 ref_11.ttt) as subq_3
  where VALUES
-- 1778818446
(
      subq_3.c0) XOR
-- 2039723618
 subq_3.c1
