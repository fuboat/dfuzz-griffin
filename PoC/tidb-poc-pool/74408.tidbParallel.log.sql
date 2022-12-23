WITH 
jennifer_0 AS (select  
    case when (1<>1) then ref_2.ttt else ref_2.ttt end
       as c0, 
    ref_2.student_id4 as c1, 
    left
-- 1864272763
(
      ref_1.ttt,
      ref_2.xxxxxxxx) as c2, 
    84 as c3, 
    ref_1.ttt as c4, 
    ref_1.xxxxxxxx as c5, 
    (select ttt from students3)
       as c6, 
    ref_2.ttt as c7, 
    ref_1.xxxxxxxx as c8, 
    (select student_id3 from students)
       as c9, 
    91 as c10, 
    case when ref_2.ttt &&
-- 1687926652
 subq_0.c1 then DAY
-- 454416748
(
        ref_2.student_id4) else DAY
-- 454416748
(
        ref_2.student_id4) end
       as c11, 
    LOG
-- 604969710
(
      ref_2.student_id4,
      ref_1.student_id4) as c12, 
    subq_0.c0 as c13
  from 
    (select  
            ref_0.xxxxxxxx as c0, 
            ref_0.student_id4 as c1
          from 
            students3 as ref_0
          where (ref_0.ttt <
-- 1359512183
 ref_0.xxxxxxxx) 
            or (ref_0.xxxxxxxx ^
-- 40610537
 ref_0.student_id4)) as subq_0
      inner join students3 as ref_1
        inner join students3 as ref_2
        on ((ref_2.ttt |
-- 1894519218
 ref_2.xxxxxxxx) 
            and (null =
-- 570073850
 null))
      on (ref_1.ttt >
-- 446340713
 ref_1.student_id4)
  where ref_2.xxxxxxxx >=
-- 150517567
 ref_2.student_id4)
select  
    nullif((select student_id2 from students)
        ,
      subq_1.c0) as c0, 
    (select student_id4 from students3)
       as c1, 
    subq_1.c0 as c2, 
    subq_1.c0 as c3, 
    case when least
-- 419708675
(
          subq_1.c0,
          subq_1.c0) &&
-- 327254586
 subq_1.c0 then subq_1.c0 else subq_1.c0 end
       as c4
  from 
    (select  
          ref_6.c3 as c0
        from 
          jennifer_0 as ref_3
            left join students as ref_4
                inner join students as ref_5
                on ((ref_5.student_id2 &&
-- 1469834481
 null) 
                    and (ref_5.student_id2 OR
-- 1112720090
 (select xxxxxxxx from students3)
                        ))
              right join jennifer_0 as ref_6
              on (ref_6.c3 MOD
-- 410409117
 ref_6.c0)
            on (ref_4.student_id3 >
-- 1566288819
 ref_6.c7)
        where (1=1)) as subq_1
  where subq_1.c0 *
-- 200747796
 VALUES
-- 420544861
(
      subq_1.c0)
