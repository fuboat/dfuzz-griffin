WITH 
jennifer_0 AS (select  
    subq_0.c2 as c0, 
    (select student_id4 from students3)
       as c1, 
    subq_0.c2 as c2, 
    subq_0.c6 as c3, 
    (select student_id from students)
       as c4, 
    subq_0.c3 as c5, 
    subq_0.c2 as c6, 
    subq_0.c6 as c7, 
    subq_0.c5 as c8
  from 
    (select  
          ref_0.student_id4 as c0, 
          ref_0.ttt as c1, 
          ref_0.ttt as c2, 
          ref_0.xxxxxxxx as c3, 
          17 as c4, 
          ref_0.student_id4 as c5, 
          ref_0.xxxxxxxx as c6
        from 
          students3 as ref_0
        where ref_0.student_id4 LIKE
-- 860516127
 ref_0.student_id4) as subq_0
  where (EXISTS (
      select  
          (select student_id4 from students3)
             as c0, 
          subq_0.c4 as c1
        from 
          students as ref_1
            right join students3 as ref_2
            on (ref_2.xxxxxxxx ^
-- 40610537
 ref_2.xxxxxxxx)
        where ref_2.ttt OR
-- 358532290
 subq_0.c3)) 
    and (subq_0.c1 <>
-- 711845894
 null)), 

jennifer_1 AS (select  
    ref_3.xxxxxxxx as c0, 
    case when (1=1) then ref_3.xxxxxxxx else ref_3.xxxxxxxx end
       as c1, 
    ref_3.ttt as c2, 
    ref_3.ttt as c3, 
    ref_3.student_id4 as c4, 
    ref_3.xxxxxxxx as c5, 
    ref_3.student_id4 as c6, 
    ref_3.xxxxxxxx as c7
  from 
    students3 as ref_3
  where GREATEST
-- 1824700010
(
      POWER
-- 2018462069
(
        ref_3.student_id4,
        ref_3.student_id4),
      ref_3.xxxxxxxx) is NULL), 

jennifer_2 AS (select  
    subq_2.c0 as c0, 
    subq_2.c0 as c1
  from 
    (select  
          subq_1.c3 as c0
        from 
          (select  
                ref_4.ttt as c0, 
                ref_4.student_id4 as c1, 
                ref_4.student_id4 as c2, 
                ref_4.student_id4 as c3, 
                ref_4.ttt as c4, 
                ref_4.student_id4 as c5, 
                (select student_id2 from students)
                   as c6, 
                ref_4.ttt as c7, 
                ref_4.xxxxxxxx as c8, 
                ref_4.student_id4 as c9, 
                ref_4.student_id4 as c10
              from 
                students3 as ref_4
              where ref_4.student_id4 <=
-- 1473442062
 ref_4.xxxxxxxx) as subq_1
        where subq_1.c8 MOD
-- 1061730690
 subq_1.c7) as subq_2
  where subq_2.c0 XOR
-- 1353436873
 subq_2.c0), 

jennifer_3 AS (select  
    case when subq_3.c6 is not NULL then subq_3.c2 else subq_3.c2 end
       as c0, 
    subq_4.c4 as c1, 
    subq_4.c8 as c2, 
    subq_4.c10 as c3
  from 
    (select  
            ref_5.xxxxxxxx as c0, 
            ref_5.student_id4 as c1, 
            ref_5.xxxxxxxx as c2, 
            16 as c3, 
            ref_5.xxxxxxxx as c4, 
            ref_5.student_id4 as c5, 
            ref_5.xxxxxxxx as c6, 
            ref_5.xxxxxxxx as c7
          from 
            students3 as ref_5
          where (null %
-- 1059961393
 ref_5.ttt) 
            and (ref_5.student_id4 |
-- 1894519218
 ref_5.ttt)) as subq_3
      right join (select  
            ref_6.student_id2 as c0, 
            21 as c1, 
            ref_6.student_id3 as c2, 
            ref_6.student_id as c3, 
            ref_6.student_id2 as c4, 
            ref_6.student_id3 as c5, 
            ref_6.student_id as c6, 
            ref_6.student_id2 as c7, 
            60 as c8, 
            ref_6.student_id as c9, 
            ref_6.student_id3 as c10, 
            ref_6.student_id3 as c11, 
            ref_6.student_id3 as c12, 
            ref_6.student_id3 as c13, 
            ref_6.student_id as c14, 
            ref_6.student_id2 as c15, 
            ref_6.student_id3 as c16, 
            ref_6.student_id as c17, 
            ref_6.student_id3 as c18, 
            ref_6.student_id3 as c19
          from 
            students as ref_6
          where (select xxxxxxxx from students3)
               |
-- 395279207
 (select ttt from students3)
              ) as subq_4
      on (subq_3.c0 =
-- 1253207672
 subq_3.c2)
  where ((1<>1)) 
    or (subq_3.c4 is NULL))
select  
    subq_5.c2 as c0, 
    coalesce(subq_5.c1,
      subq_5.c1) as c1
  from 
    (select  
          ref_9.c0 as c0, 
          nullif(ref_10.c0,
            ref_10.c2) as c1, 
          ref_10.c8 as c2, 
          ref_8.c0 as c3, 
          ref_8.c0 as c4
        from 
          jennifer_3 as ref_7
                left join jennifer_2 as ref_8
                on (null &
-- 1548233367
 19)
              right join jennifer_3 as ref_9
              on (((select ttt from students3)
                       &
-- 1548233367
 ref_9.c1) 
                  or (ref_9.c2 ^
-- 1404196431
 ref_7.c1))
            inner join jennifer_0 as ref_10
            on (((ref_7.c3 <
-- 601385644
 ref_10.c6) 
                  or ((select xxxxxxxx from students3)
                       <=
-- 2113903881
 (select xxxxxxxx from students3)
                      )) 
                or (ref_10.c8 !=
-- 783368690
 ref_10.c2))
        where ref_9.c1 is not NULL) as subq_5
  where VALUES
-- 146266066
(
      subq_5.c2) OR
-- 1369356620
 subq_5.c0
