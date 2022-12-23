WITH 
jennifer_0 AS (select  
    case when (1=1) then ref_2.student_id2 else ref_2.student_id2 end
       as c0, 
    subq_0.c1 as c1, 
    nullif(ref_3.student_id4,
      subq_0.c4) as c2
  from 
    (select  
            ref_0.student_id2 as c0, 
            ref_0.student_id2 as c1, 
            ref_0.student_id as c2, 
            ref_0.student_id as c3, 
            ref_0.student_id3 as c4, 
            ref_0.student_id2 as c5, 
            ref_0.student_id as c6
          from 
            students as ref_0
          where ref_0.student_id2 |
-- 2033505236
 ref_0.student_id3) as subq_0
      inner join students as ref_1
          left join students as ref_2
          on ((1=1))
        left join students3 as ref_3
        on ((ref_3.ttt is NULL) 
            or (ref_3.xxxxxxxx is NULL))
      on (subq_0.c4 <=
-- 1884167637
 subq_0.c3)
  where ref_2.student_id2 is not NULL), 

jennifer_1 AS (select  
    subq_1.c1 as c0, 
    subq_1.c5 as c1, 
    subq_1.c3 as c2, 
    subq_1.c0 as c3, 
    subq_1.c3 as c4, 
    subq_1.c2 as c5, 
    subq_1.c3 as c6, 
    subq_1.c3 as c7, 
    subq_1.c5 as c8, 
    subq_1.c0 as c9, 
    subq_1.c0 as c10
  from 
    (select  
          ref_4.student_id4 as c0, 
          case when ref_4.student_id4 LIKE
-- 136495343
 ref_4.ttt then ref_4.xxxxxxxx else ref_4.xxxxxxxx end
             as c1, 
          ref_4.student_id4 as c2, 
          ref_4.xxxxxxxx as c3, 
          ref_4.ttt as c4, 
          ref_4.xxxxxxxx as c5
        from 
          students3 as ref_4
        where ref_4.student_id4 MOD
-- 1061730690
 ref_4.ttt) as subq_1
  where case when subq_1.c5 =
-- 1046741222
 subq_1.c3 then subq_1.c4 else subq_1.c4 end
       >=
-- 110613202
 subq_1.c4)
select  
    ref_7.student_id3 as c0, 
    ref_8.student_id4 as c1, 
    subq_2.c0 as c2
  from 
    (select  
            ref_5.c0 as c0, 
            ref_5.c0 as c1, 
            ref_5.c0 as c2, 
            ref_5.c2 as c3
          from 
            jennifer_0 as ref_5
          where (null &&
-- 660260756
 ref_5.c1) 
            or ((1=1))) as subq_2
      inner join students3 as ref_6
            left join students as ref_7
            on ((1<>1))
          inner join students3 as ref_8
          on ((ref_6.ttt &
-- 84353895
 ref_8.ttt) 
              and ((ref_7.student_id3 <>
-- 588219756
 ref_6.xxxxxxxx) 
                and (ref_6.ttt <
-- 1359512183
 ref_7.student_id2)))
        right join students as ref_9
        on (ref_6.xxxxxxxx >
-- 648031326
 ref_8.xxxxxxxx)
      on ((1=1))
  where ref_8.student_id4 <=
-- 1884167637
 VALUES
-- 332682669
(
      ref_9.student_id)
