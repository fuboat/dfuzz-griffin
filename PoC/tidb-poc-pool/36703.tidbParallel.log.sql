WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1
  from 
    (select  
          ref_0.student_id3 as c0
        from 
          students as ref_0
        where null <=
-- 766349565
 (select xxxxxxxx from students3)
            ) as subq_0
  where (select ttt from students3)
       |
-- 895465662
 coalesce(subq_0.c0,
      subq_0.c0)), 

jennifer_1 AS (select  
    subq_1.c2 as c0
  from 
    (select  
          ref_1.ttt as c0, 
          ref_1.ttt as c1, 
          ref_1.xxxxxxxx as c2, 
          ref_1.student_id4 as c3
        from 
          students3 as ref_1
        where ref_1.xxxxxxxx XOR
-- 972341130
 ref_1.student_id4) as subq_1
  where subq_1.c1 <>
-- 221715416
 (select xxxxxxxx from students3)
      ), 

jennifer_2 AS (select  
    ref_10.student_id2 as c0, 
    coalesce((select student_id3 from students)
        ,
      ref_4.student_id) as c1, 
    ref_6.xxxxxxxx as c2, 
    ref_3.xxxxxxxx as c3, 
    ref_7.xxxxxxxx as c4, 
    ref_3.ttt as c5, 
    ref_7.xxxxxxxx as c6, 
    ref_8.ttt as c7, 
    case when null LIKE
-- 1053031425
 COALESCE
-- 1281592711
(
          ref_6.xxxxxxxx,
          ref_5.xxxxxxxx) then (select student_id4 from students3)
         else (select student_id4 from students3)
         end
       as c8
  from 
    students3 as ref_2
      left join students3 as ref_3
            inner join students as ref_4
            on ((ref_3.ttt <
-- 2053749517
 ref_3.xxxxxxxx) 
                and (ref_3.xxxxxxxx is not NULL))
          left join students3 as ref_5
          on (ref_5.ttt |
-- 437098358
 ref_5.xxxxxxxx)
        inner join students3 as ref_6
              right join students3 as ref_7
              on (ref_6.xxxxxxxx is NULL)
            right join students3 as ref_8
            on ((1<>1))
          inner join students as ref_9
            right join students as ref_10
            on (null |
-- 138945954
 (select ttt from students3)
                  )
          on (ref_7.xxxxxxxx >
-- 1647613592
 ref_7.xxxxxxxx)
        on ((1<>1))
      on (ref_9.student_id <
-- 1880889181
 ref_6.xxxxxxxx)
  where ref_10.student_id >
-- 291433477
 VALUES
-- 1616585254
(
      ref_7.student_id4)), 

jennifer_3 AS (select  
    subq_2.c0 as c0, 
    subq_2.c0 as c1, 
    ref_14.student_id as c2, 
    ref_14.student_id as c3, 
    ref_11.student_id as c4, 
    ref_11.student_id3 as c5, 
    ref_11.student_id3 as c6, 
    ref_11.student_id2 as c7, 
    (select student_id3 from students)
       as c8
  from 
    students as ref_11
      inner join (select  
              ref_12.student_id3 as c0, 
              ref_12.student_id as c1, 
              ref_13.student_id as c2, 
              ref_13.student_id2 as c3, 
              ref_13.student_id3 as c4, 
              ref_13.student_id as c5, 
              ref_13.student_id as c6
            from 
              students as ref_12
                right join students as ref_13
                on (null <=
-- 1485052825
 null)
            where 1 is not NULL) as subq_2
        right join students as ref_14
        on (null &&
-- 1610885833
 ref_14.student_id)
      on ((select ttt from students3)
             |
-- 437098358
 ADDDATE
-- 571275383
(
            (select xxxxxxxx from students3)
              ,
            (select ttt from students3)
              ))
  where (LOG
-- 418724538
(
        ref_11.student_id,
        (select ttt from students3)
          ) &
-- 1783032263
 subq_2.c1) 
    and (subq_2.c6 %
-- 1565893966
 (select xxxxxxxx from students3)
        ))
select  
    ref_15.c0 as c0, 
    ref_15.c0 as c1, 
    ref_15.c4 as c2, 
    nullif(ref_15.c1,
      ref_15.c0) as c3, 
    ref_15.c8 as c4, 
    ref_15.c7 as c5
  from 
    jennifer_2 as ref_15
  where ref_15.c5 !=
-- 379783181
 ref_15.c3
