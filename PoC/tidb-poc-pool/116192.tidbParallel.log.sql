WITH 
jennifer_0 AS (select  
    CHAR
-- 381477694
(
      subq_2.c0) as c0, 
    ref_1.student_id2 as c1, 
    subq_1.c1 as c2, 
    (select xxxxxxxx from students3)
       as c3
  from 
    (select  
                ref_0.student_id as c0, 
                4 as c1, 
                ref_0.student_id as c2, 
                ref_0.student_id3 as c3
              from 
                students as ref_0
              where (1=1)) as subq_0
          left join students as ref_1
          on (null &
-- 400889327
 (select ttt from students3)
                )
        inner join (select  
              ref_2.student_id4 as c0, 
              ref_2.xxxxxxxx as c1, 
              ref_2.ttt as c2, 
              ref_2.student_id4 as c3, 
              ref_2.ttt as c4, 
              ref_2.xxxxxxxx as c5
            from 
              students3 as ref_2
            where EXISTS (
              select  
                  ref_2.student_id4 as c0, 
                  ref_3.student_id4 as c1
                from 
                  students3 as ref_3
                where EXISTS (
                  select  
                      ref_3.ttt as c0, 
                      (select student_id from students)
                         as c1, 
                      ref_4.ttt as c2, 
                      ref_2.ttt as c3, 
                      ref_3.xxxxxxxx as c4, 
                      ref_3.xxxxxxxx as c5, 
                      ref_2.ttt as c6, 
                      ref_3.ttt as c7, 
                      ref_2.student_id4 as c8, 
                      ref_4.student_id4 as c9, 
                      ref_3.student_id4 as c10, 
                      ref_2.student_id4 as c11, 
                      ref_2.xxxxxxxx as c12, 
                      ref_4.ttt as c13, 
                      ref_2.xxxxxxxx as c14
                    from 
                      students3 as ref_4
                    where (ref_4.xxxxxxxx >
-- 2114168275
 27) 
                      and ((1=1))))) as subq_1
        on (subq_0.c0 >=
-- 146092376
 null)
      inner join (select  
            ref_5.student_id as c0, 
            ref_5.student_id3 as c1, 
            ref_5.student_id as c2, 
            ref_5.student_id2 as c3, 
            ref_5.student_id as c4, 
            ref_5.student_id3 as c5, 
            (select student_id from students)
               as c6, 
            ref_5.student_id as c7, 
            ref_5.student_id3 as c8, 
            ref_5.student_id as c9, 
            ref_5.student_id as c10
          from 
            students as ref_5
          where (1<>1)) as subq_2
      on (subq_1.c4 <>
-- 1581908968
 null)
  where subq_2.c2 &&
-- 1198335280
 subq_1.c2), 

jennifer_1 AS (select  
    subq_4.c1 as c0, 
    subq_4.c0 as c1, 
    subq_4.c1 as c2
  from 
    (select  
          subq_3.c0 as c0, 
          subq_3.c1 as c1, 
          subq_3.c1 as c2, 
          subq_3.c0 as c3, 
          subq_3.c0 as c4, 
          subq_3.c0 as c5
        from 
          (select  
                ref_6.student_id4 as c0, 
                ref_6.ttt as c1
              from 
                students3 as ref_6
              where EXISTS (
                select  
                    ref_7.xxxxxxxx as c0, 
                    ref_7.xxxxxxxx as c1, 
                    ref_6.student_id4 as c2, 
                    ref_7.xxxxxxxx as c3
                  from 
                    students3 as ref_7
                  where ref_6.ttt &&
-- 1692812949
 ref_6.xxxxxxxx)) as subq_3
        where (1<>1)) as subq_4
  where YEARWEEK
-- 720528026
(
      subq_4.c1,
      subq_4.c1) is NULL), 

jennifer_2 AS (select  
    ref_8.ttt as c0
  from 
    students3 as ref_8
  where (null |
-- 1683955381
 ref_8.student_id4) 
    or (ref_8.ttt <=
-- 177459948
 ref_8.ttt))
select  
    subq_5.c1 as c0
  from 
    (select  
            ref_9.c1 as c0, 
            ref_9.c2 as c1, 
            ref_9.c0 as c2
          from 
            jennifer_0 as ref_9
              right join jennifer_1 as ref_10
              on (ref_9.c3 ^
-- 1007378125
 ref_9.c3)
          where ((ref_9.c1 OR
-- 527281209
 ref_10.c0) 
              or (ref_10.c1 XOR
-- 1571667694
 ref_9.c1)) 
            and (((ref_9.c3 !=
-- 1639672320
 null) 
                or (35 is not NULL)) 
              or (ref_10.c2 >=
-- 557867750
 null))) as subq_5
      right join (select  
            ref_11.student_id4 as c0, 
            ref_11.xxxxxxxx as c1
          from 
            students3 as ref_11
          where ref_11.student_id4 ^
-- 790104068
 ref_11.student_id4) as subq_6
      on (subq_5.c2 is NULL)
  where subq_5.c1 ||
-- 176802398
 VALUES
-- 462216090
(
      subq_6.c1)
