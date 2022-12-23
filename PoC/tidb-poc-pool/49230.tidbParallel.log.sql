WITH 
jennifer_0 AS (select  
    coalesce(case when case when EXISTS (
              select  
                  subq_0.c0 as c0, 
                  24 as c1, 
                  14 as c2, 
                  ref_1.student_id2 as c3, 
                  (select student_id from students)
                     as c4, 
                  ref_1.student_id as c5
                from 
                  students as ref_1
                where subq_0.c0 ^
-- 414588637
 subq_0.c0) then null else null end
             <
-- 510935322
 subq_0.c0 then subq_0.c0 else subq_0.c0 end
        ,
      subq_0.c0) as c0, 
    subq_0.c0 as c1, 
    subq_0.c0 as c2, 
    subq_0.c0 as c3, 
    nullif((select student_id4 from students3)
        ,
      10) as c4, 
    subq_0.c0 as c5, 
    coalesce(25,
      PERIOD_ADD
-- 1796259998
(
        subq_0.c0,
        null)) as c6, 
    case when subq_0.c0 !=
-- 2098076555
 subq_0.c0 then subq_0.c0 else subq_0.c0 end
       as c7, 
    subq_0.c0 as c8
  from 
    (select  
          ref_0.ttt as c0
        from 
          students3 as ref_0
        where (select ttt from students3)
             =
-- 1486431803
 ref_0.ttt) as subq_0
  where null |
-- 1208767794
 null), 

jennifer_1 AS (select  
    subq_2.c2 as c0, 
    subq_2.c3 as c1
  from 
    (select  
          subq_1.c8 as c0, 
          subq_1.c0 as c1, 
          subq_1.c3 as c2, 
          subq_1.c1 as c3, 
          subq_1.c5 as c4, 
          subq_1.c6 as c5, 
          subq_1.c2 as c6, 
          subq_1.c2 as c7, 
          subq_1.c0 as c8
        from 
          (select  
                ref_2.student_id4 as c0, 
                ref_2.ttt as c1, 
                ref_2.xxxxxxxx as c2, 
                ref_2.xxxxxxxx as c3, 
                ref_2.xxxxxxxx as c4, 
                ref_2.student_id4 as c5, 
                ref_2.student_id4 as c6, 
                ref_2.xxxxxxxx as c7, 
                ref_2.student_id4 as c8
              from 
                students3 as ref_2
              where ref_2.student_id4 <
-- 1989376720
 ref_2.xxxxxxxx) as subq_1
        where subq_1.c5 is NULL) as subq_2
  where subq_2.c6 &&
-- 48383758
 case when (subq_2.c3 <
-- 1763838961
 subq_2.c1) 
        and (subq_2.c3 /
-- 773002459
 subq_2.c8) then subq_2.c3 else subq_2.c3 end
      ), 

jennifer_2 AS (select  
    subq_3.c6 as c0, 
    subq_3.c8 as c1, 
    subq_3.c3 as c2, 
    subq_3.c3 as c3, 
    subq_3.c0 as c4, 
    subq_3.c12 as c5, 
    subq_3.c0 as c6, 
    83 as c7, 
    pow
-- 432031850
(
      DATEDIFF
-- 491336469
(
        case when (((select ttt from students3)
                   %
-- 1971428778
 null) 
              and ((select ttt from students3)
                   &
-- 223519192
 null)) 
            or (((1=1)) 
              and ((1=1))) then null else null end
          ,
        nullif((select ttt from students3)
            ,
          (select ttt from students3)
            )),
      subq_3.c7) as c8
  from 
    (select  
          ref_3.student_id3 as c0, 
          ref_4.student_id as c1, 
          ref_4.student_id3 as c2, 
          coalesce(ref_4.student_id3,
            ref_3.student_id3) as c3, 
          ref_4.student_id2 as c4, 
          54 as c5, 
          ref_3.student_id2 as c6, 
          ref_3.student_id as c7, 
          ref_4.student_id2 as c8, 
          ref_3.student_id3 as c9, 
          ref_3.student_id as c10, 
          ref_3.student_id3 as c11, 
          ref_3.student_id as c12, 
          ref_3.student_id as c13
        from 
          students as ref_3
            inner join students as ref_4
            on (ref_4.student_id2 >
-- 646171488
 36)
        where (null <
-- 1989510815
 null) 
          or (((select ttt from students3)
                 >=
-- 840359045
 (select ttt from students3)
                ) 
            and (ref_4.student_id2 >
-- 706669428
 null))) as subq_3
  where subq_3.c13 is NULL)
select  
    29 as c0, 
    coalesce(subq_5.c0,
      subq_4.c1) as c1, 
    ref_7.c1 as c2, 
    ref_7.c1 as c3, 
    subq_5.c0 as c4, 
    (select student_id3 from students)
       as c5, 
    ref_7.c1 as c6
  from 
    (select  
            ref_6.c8 as c0, 
            ref_5.student_id3 as c1, 
            ref_6.c7 as c2
          from 
            students as ref_5
              inner join jennifer_2 as ref_6
              on ((select ttt from students3)
                     OR
-- 1185030710
 ref_6.c8)
          where ref_5.student_id3 <
-- 1989376720
 ref_6.c8) as subq_4
      left join jennifer_1 as ref_7
        inner join (select  
              ref_8.student_id as c0
            from 
              students as ref_8
            where ref_8.student_id2 is not NULL) as subq_5
        on (ref_7.c0 <
-- 587771051
 (select student_id from students)
              )
      on ((1=1))
  where VALUES
-- 760014823
(
      ref_7.c1) &
-- 788193961
 ref_7.c0
