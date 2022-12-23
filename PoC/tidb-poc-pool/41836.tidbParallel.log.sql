WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c2 as c1, 
    subq_0.c6 as c2, 
    subq_0.c5 as c3, 
    subq_0.c6 as c4, 
    subq_0.c7 as c5, 
    subq_0.c0 as c6, 
    subq_0.c2 as c7, 
    subq_0.c4 as c8, 
    subq_0.c5 as c9, 
    subq_0.c1 as c10, 
    (select ttt from students3)
       as c11, 
    subq_0.c1 as c12, 
    concat
-- 1246940183
(
      null) as c13, 
    subq_0.c3 as c14, 
    (select student_id2 from students)
       as c15
  from 
    (select  
          ref_0.student_id2 as c0, 
          82 as c1, 
          ref_0.student_id2 as c2, 
          ref_0.student_id2 as c3, 
          ref_0.student_id as c4, 
          (select student_id3 from students)
             as c5, 
          30 as c6, 
          ref_0.student_id3 as c7
        from 
          students as ref_0
        where (select ttt from students3)
             ^
-- 78432299
 ref_0.student_id2) as subq_0
  where 26 is NULL), 

jennifer_1 AS (select  
    ref_3.student_id as c0, 
    case when ref_2.xxxxxxxx is not NULL then ref_3.student_id else ref_3.student_id end
       as c1, 
    54 as c2, 
    ref_3.student_id as c3, 
    ref_2.student_id4 as c4, 
    INTERVAL
-- 1971813271
(
      nullif(ref_3.student_id3,
        ref_4.student_id4),
      ref_2.student_id4) as c5, 
    ref_2.xxxxxxxx as c6, 
    ref_3.student_id as c7
  from 
    (select  
              ref_1.ttt as c0, 
              ref_1.student_id4 as c1, 
              ref_1.ttt as c2, 
              ref_1.ttt as c3, 
              ref_1.ttt as c4, 
              ref_1.xxxxxxxx as c5, 
              ref_1.student_id4 as c6, 
              ref_1.ttt as c7, 
              55 as c8, 
              ref_1.ttt as c9, 
              ref_1.xxxxxxxx as c10
            from 
              students3 as ref_1
            where ref_1.student_id4 is not NULL) as subq_1
        right join students3 as ref_2
          left join students as ref_3
          on (ref_3.student_id2 <>
-- 156275812
 ref_2.student_id4)
        on (subq_1.c6 *
-- 65767522
 ref_3.student_id2)
      inner join students3 as ref_4
      on ((1<>1))
  where subq_1.c10 &
-- 200600487
 VALUES
-- 709248977
(
      subq_1.c6)), 

jennifer_2 AS (select  
    subq_2.c3 as c0
  from 
    (select  
          ref_7.ttt as c0, 
          ref_5.student_id4 as c1, 
          ref_7.xxxxxxxx as c2, 
          ref_7.student_id4 as c3
        from 
          students3 as ref_5
              left join students3 as ref_6
              on (ref_6.ttt <>
-- 2141416429
 ref_6.student_id4)
            left join students3 as ref_7
            on (((1=1)) 
                or (ref_6.xxxxxxxx !=
-- 1098526873
 ref_7.ttt))
        where (ref_6.xxxxxxxx ||
-- 1346293807
 ref_7.student_id4) 
          and ((1=1))) as subq_2
  where nullif(subq_2.c3,
      subq_2.c1) AND
-- 60308425
 subq_2.c1), 

jennifer_3 AS (select  
    nullif(ref_10.student_id4,
      ref_10.student_id4) as c0
  from 
    (select  
            ref_9.xxxxxxxx as c0
          from 
            students as ref_8
              right join students3 as ref_9
              on ((ref_9.ttt >
-- 865640296
 ref_9.ttt) 
                  and (ref_9.xxxxxxxx OR
-- 1223650303
 (select student_id from students)
                      ))
          where ref_9.student_id4 =
-- 2140735740
 ref_9.ttt) as subq_3
      inner join students3 as ref_10
        inner join students as ref_11
        on (ref_10.xxxxxxxx is NULL)
      on (ref_10.student_id4 !=
-- 469283917
 null)
  where (ref_10.ttt |
-- 1819919772
 subq_3.c0) 
    or ((select student_id3 from students)
         is NULL))
select  
    ref_12.c0 as c0, 
    ref_12.c0 as c1, 
    subq_4.c3 as c2, 
    ref_14.c5 as c3, 
    subq_4.c2 as c4, 
    subq_4.c2 as c5, 
    ref_14.c1 as c6
  from 
    jennifer_3 as ref_12
        inner join (select  
              ref_13.student_id3 as c0, 
              ref_13.student_id as c1, 
              (select student_id from students)
                 as c2, 
              ref_13.student_id3 as c3
            from 
              students as ref_13
            where (select xxxxxxxx from students3)
                 =
-- 1182002039
 null) as subq_4
        on (ref_12.c0 = subq_4.c0 )
      inner join jennifer_1 as ref_14
      on ((select ttt from students3)
             |
-- 1819919772
 ref_14.c5)
  where ref_12.c0 is not NULL
