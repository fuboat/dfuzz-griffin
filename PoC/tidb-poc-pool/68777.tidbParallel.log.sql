WITH 
jennifer_0 AS (select  
    ref_0.ttt as c0, 
    ref_0.ttt as c1, 
    ref_0.ttt as c2
  from 
    students3 as ref_0
  where ref_0.student_id4 is NULL)
select  
    subq_0.c1 as c0, 
    ref_3.student_id4 as c1, 
    ref_2.student_id3 as c2, 
    ref_3.ttt as c3, 
    subq_0.c0 as c4, 
    subq_0.c0 as c5, 
    case when (ref_2.student_id3 &&
-- 221558440
 ref_5.ttt) 
        and (ref_5.student_id4 <
-- 1012502954
 STRCMP
-- 920670038
(
            null,
            ref_3.ttt)) then ref_2.student_id2 else ref_2.student_id2 end
       as c6, 
    case when ref_4.xxxxxxxx |
-- 216588711
 subq_0.c1 then 3 else 3 end
       as c7, 
    94 as c8, 
    PERIOD_DIFF
-- 503984129
(
      ref_5.student_id4,
      ref_3.ttt) as c9, 
    case when (1=1) then ref_4.ttt else ref_4.ttt end
       as c10, 
    90 as c11, 
    (select ttt from students3)
       as c12, 
    ref_1.student_id3 as c13, 
    subq_0.c1 as c14
  from 
    students as ref_1
        left join students as ref_2
        on ((select xxxxxxxx from students3)
               AND
-- 1498617647
 (select xxxxxxxx from students3)
              )
      inner join students3 as ref_3
          inner join students3 as ref_4
            left join students3 as ref_5
            on ((ref_4.student_id4 >
-- 1927495994
 ref_4.ttt) 
                and ((ref_4.student_id4 is not NULL) 
                  or ((1=1))))
          on ((1=1))
        right join (select  
              ref_6.ttt as c0, 
              ref_6.ttt as c1
            from 
              students3 as ref_6
            where ref_6.ttt MOD
-- 2002495425
 ref_6.xxxxxxxx) as subq_0
        on (ref_5.ttt = subq_0.c0 )
      on (ref_1.student_id OR
-- 970925433
 ref_5.xxxxxxxx)
  where ref_5.xxxxxxxx |
-- 1959343768
 ATAN2
-- 1162088421
(
      VALUES
-- 103827878
(
        ref_5.xxxxxxxx),
      ref_4.xxxxxxxx)
