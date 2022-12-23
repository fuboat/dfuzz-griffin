WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0
  from 
    (select  
          ref_0.student_id4 as c0, 
          ref_1.student_id3 as c1, 
          ref_1.student_id2 as c2
        from 
          students3 as ref_0
            left join students as ref_1
            on ((1<>1))
        where EXISTS (
          select  
              ref_0.xxxxxxxx as c0, 
              ref_0.student_id4 as c1, 
              ref_0.student_id4 as c2, 
              ref_0.ttt as c3, 
              ref_0.ttt as c4, 
              ref_2.xxxxxxxx as c5, 
              ref_1.student_id3 as c6, 
              (select xxxxxxxx from students3)
                 as c7
            from 
              students3 as ref_2
            where ref_0.xxxxxxxx XOR
-- 2001625606
 ref_2.ttt)) as subq_0
  where abs
-- 372005485
(
      subq_0.c2) %
-- 2091902044
 (select ttt from students3)
      ), 

jennifer_1 AS (select  
    subq_1.c1 as c0
  from 
    students as ref_3
      inner join (select  
            ref_4.ttt as c0, 
            ref_4.ttt as c1, 
            ref_4.student_id4 as c2, 
            ref_4.xxxxxxxx as c3, 
            (select student_id2 from students)
               as c4, 
            ref_4.student_id4 as c5, 
            ref_4.student_id4 as c6, 
            ref_4.xxxxxxxx as c7, 
            ref_4.student_id4 as c8, 
            ref_4.student_id4 as c9, 
            ref_4.ttt as c10, 
            ref_4.ttt as c11, 
            ref_4.xxxxxxxx as c12
          from 
            students3 as ref_4
          where ref_4.xxxxxxxx XOR
-- 2001625606
 ref_4.ttt) as subq_1
      on (subq_1.c10 MOD
-- 210233664
 subq_1.c5)
  where EXISTS (
    select  
        subq_1.c1 as c0, 
        ref_7.student_id2 as c1, 
        ref_7.student_id as c2, 
        subq_1.c11 as c3, 
        ref_6.ttt as c4, 
        ref_5.student_id3 as c5, 
        subq_1.c12 as c6, 
        case when subq_1.c11 *
-- 2073829296
 subq_1.c6 then ref_6.xxxxxxxx else ref_6.xxxxxxxx end
           as c7, 
        case when (1<>1) then ref_7.student_id else ref_7.student_id end
           as c8, 
        subq_1.c5 as c9, 
        93 as c10, 
        ref_5.student_id3 as c11, 
        ref_3.student_id2 as c12, 
        ref_3.student_id2 as c13, 
        subq_1.c0 as c14, 
        ref_7.student_id3 as c15, 
        ref_6.ttt as c16, 
        ref_3.student_id2 as c17, 
        ref_5.student_id2 as c18, 
        ref_6.student_id4 as c19, 
        coalesce(ref_6.xxxxxxxx,
          subq_1.c7) as c20, 
        ref_6.xxxxxxxx as c21, 
        ref_3.student_id as c22, 
        ref_7.student_id2 as c23, 
        subq_1.c2 as c24, 
        ref_3.student_id as c25, 
        ref_6.xxxxxxxx as c26
      from 
        students as ref_5
            inner join students3 as ref_6
            on ((subq_1.c6 /
-- 1279130564
 ref_6.xxxxxxxx) 
                and ((subq_1.c12 >=
-- 1072058703
 ref_6.ttt) 
                  or (subq_1.c3 <>
-- 346174174
 subq_1.c11)))
          left join students as ref_7
          on (subq_1.c12 ||
-- 2045156839
 ref_7.student_id2)
      where null XOR
-- 2001625606
 ref_6.ttt))
select  
    ref_9.student_id2 as c0, 
    ref_11.xxxxxxxx as c1, 
    ref_11.student_id4 as c2, 
    ref_15.ttt as c3, 
    ref_12.ttt as c4, 
    ref_14.ttt as c5, 
    ref_13.ttt as c6, 
    ref_14.xxxxxxxx as c7, 
    ref_10.xxxxxxxx as c8, 
    DAYOFMONTH
-- 155086855
(
      ref_9.student_id) as c9
  from 
    jennifer_0 as ref_8
      inner join students as ref_9
          left join students3 as ref_10
              right join students3 as ref_11
              on (ref_10.student_id4 /
-- 76556243
 ref_11.student_id4)
            inner join students3 as ref_12
              right join students3 as ref_13
              on (ref_12.xxxxxxxx LIKE
-- 41780031
 ref_12.ttt)
            on (ref_13.xxxxxxxx ||
-- 693441153
 ref_10.ttt)
          on (null AND
-- 1681614270
 ref_10.xxxxxxxx)
        left join students3 as ref_14
          inner join students3 as ref_15
          on (ref_15.ttt <
-- 1338803123
 ref_15.student_id4)
        on (ref_14.ttt *
-- 540672475
 ref_13.ttt)
      on (ref_9.student_id3 /
-- 76556243
 ref_13.student_id4)
  where ref_15.ttt <>
-- 1016427366
 VALUES
-- 739208291
(
      ref_14.student_id4)
