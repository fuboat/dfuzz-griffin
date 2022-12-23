WITH 
jennifer_0 AS (select  
    ref_0.xxxxxxxx as c0, 
    ref_0.ttt as c1, 
    nullif(ref_0.xxxxxxxx,
      ref_0.xxxxxxxx) as c2, 
    ref_0.ttt as c3, 
    ref_0.ttt as c4, 
    ref_0.student_id4 as c5, 
    case when ref_0.ttt <
-- 1362407396
 ref_0.ttt then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
       as c6, 
    ref_0.xxxxxxxx as c7, 
    ref_0.student_id4 as c8, 
    nullif(case when EXISTS (
          select  
              ref_1.student_id3 as c0, 
              ref_0.ttt as c1, 
              ref_0.student_id4 as c2, 
              (select student_id3 from students)
                 as c3, 
              ref_1.student_id3 as c4, 
              ref_0.student_id4 as c5
            from 
              students as ref_1
            where EXISTS (
              select  
                  ref_2.student_id3 as c0, 
                  ref_2.student_id2 as c1, 
                  ref_2.student_id2 as c2, 
                  ref_0.xxxxxxxx as c3, 
                  20 as c4, 
                  ref_1.student_id3 as c5, 
                  ref_1.student_id3 as c6, 
                  ref_1.student_id3 as c7, 
                  ref_2.student_id3 as c8, 
                  ref_0.student_id4 as c9
                from 
                  students as ref_2
                where (ref_0.ttt >
-- 1724694082
 ref_0.xxxxxxxx) 
                  or ((select ttt from students3)
                       ^
-- 730268714
 ref_0.ttt))) then ref_0.student_id4 else ref_0.student_id4 end
        ,
      ref_0.student_id4) as c9, 
    case when ((1<>1)) 
        or (((select ttt from students3)
               XOR
-- 1667134136
 ref_0.student_id4) 
          or ((((1<>1)) 
              and (ref_0.student_id4 &
-- 526055435
 ref_0.ttt)) 
            or (ref_0.student_id4 =
-- 2110122439
 ref_0.student_id4))) then ref_0.student_id4 else ref_0.student_id4 end
       as c10, 
    ref_0.xxxxxxxx as c11
  from 
    students3 as ref_0
  where ref_0.xxxxxxxx MOD
-- 1863519112
 null), 

jennifer_1 AS (select  
    ref_3.student_id2 as c0, 
    ref_3.student_id3 as c1, 
    (select xxxxxxxx from students3)
       as c2, 
    ref_3.student_id3 as c3, 
    (select student_id3 from students)
       as c4, 
    ref_3.student_id2 as c5, 
    ref_3.student_id2 as c6, 
    81 as c7, 
    ref_3.student_id as c8, 
    DATEDIFF
-- 563108957
(
      ref_3.student_id3,
      (select xxxxxxxx from students3)
        ) as c9, 
    ref_3.student_id2 as c10
  from 
    students as ref_3
  where coalesce(case when (null &&
-- 968728872
 ref_3.student_id) 
          and (ref_3.student_id >
-- 1228015056
 ref_3.student_id3) then (select ttt from students3)
           else (select ttt from students3)
           end
        ,
      nullif(TRUNCATE
-- 1838076139
(
          null,
          (select ttt from students3)
            ),
        null)) &&
-- 2112528260
 COALESCE
-- 732048599
(
      null))
select  
    ref_4.student_id as c0
  from 
    students as ref_4
  where EXISTS (
    select  
        ref_4.student_id as c0, 
        case when ((ref_5.xxxxxxxx ^
-- 1660641217
 ref_5.xxxxxxxx) 
              or ((1=1))) 
            and (ref_5.student_id4 is NULL) then ref_4.student_id3 else ref_4.student_id3 end
           as c1, 
        subq_0.c2 as c2, 
        ref_5.ttt as c3, 
        subq_0.c0 as c4, 
        ref_4.student_id as c5, 
        ref_5.xxxxxxxx as c6, 
        subq_0.c4 as c7, 
        ref_5.student_id4 as c8
      from 
        students3 as ref_5
          right join (select  
                35 as c0, 
                (select student_id4 from students3)
                   as c1, 
                ref_4.student_id3 as c2, 
                ref_6.student_id as c3, 
                ref_4.student_id3 as c4
              from 
                students as ref_6
              where (EXISTS (
                  select  
                      ref_7.student_id4 as c0
                    from 
                      students3 as ref_7
                    where (ref_6.student_id3 AND
-- 795959058
 ref_7.ttt) 
                      or ((1=1)))) 
                or (ref_4.student_id2 =
-- 2058375451
 (select xxxxxxxx from students3)
                    )) as subq_0
          on (ref_5.student_id4 = subq_0.c0 )
      where VALUES
-- 191860517
(
          ref_5.xxxxxxxx) !=
-- 388568830
 ref_5.xxxxxxxx)
