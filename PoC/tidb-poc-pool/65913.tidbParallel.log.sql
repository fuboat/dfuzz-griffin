WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    (select student_id4 from students3)
       as c1, 
    subq_0.c0 as c2, 
    subq_0.c1 as c3, 
    subq_0.c0 as c4, 
    subq_0.c0 as c5, 
    subq_0.c1 as c6, 
    subq_0.c1 as c7, 
    nullif(subq_0.c1,
      subq_0.c2) as c8
  from 
    (select  
          45 as c0, 
          ref_0.ttt as c1, 
          ref_0.ttt as c2
        from 
          students3 as ref_0
        where ref_0.student_id4 is NULL) as subq_0
  where (((33 ^
-- 1152645729
 subq_0.c0) 
        or ((1<>1))) 
      and (subq_0.c1 is NULL)) 
    or (((1=1)) 
      and ((select xxxxxxxx from students3)
           &
-- 1469348094
 null))), 

jennifer_1 AS (select  
    ref_4.student_id3 as c0, 
    ref_10.student_id4 as c1, 
    ref_4.student_id3 as c2, 
    ref_6.student_id as c3, 
    ref_4.student_id as c4, 
    ref_10.xxxxxxxx as c5, 
    ref_5.xxxxxxxx as c6, 
    nullif(ref_7.student_id3,
      ref_3.student_id3) as c7, 
    ref_4.student_id2 as c8, 
    ref_7.student_id3 as c9, 
    ref_1.ttt as c10, 
    ref_1.xxxxxxxx as c11
  from 
    students3 as ref_1
          inner join students as ref_2
              right join students as ref_3
              on (null &
-- 2053999932
 null)
            left join students as ref_4
            on (null /
-- 1350573793
 ref_4.student_id)
          on (ref_2.student_id2 <>
-- 2113903881
 ref_1.ttt)
        inner join students3 as ref_5
        on (ref_5.xxxxxxxx !=
-- 2145174067
 ref_5.student_id4)
      right join students as ref_6
          inner join students as ref_7
            right join students3 as ref_8
              inner join students3 as ref_9
              on (ref_8.student_id4 = ref_9.student_id4 )
            on (ref_7.student_id /
-- 1960709859
 ref_8.ttt)
          on (ref_6.student_id3 *
-- 2077486715
 ref_8.student_id4)
        inner join students3 as ref_10
        on ((1<>1))
      on (ref_5.xxxxxxxx &&
-- 1633108117
 ref_10.ttt)
  where EXISTS (
    select  
        ref_5.xxxxxxxx as c0, 
        ref_3.student_id2 as c1, 
        16 as c2, 
        19 as c3, 
        (select student_id3 from students)
           as c4, 
        ref_3.student_id3 as c5, 
        ref_3.student_id as c6, 
        ref_3.student_id3 as c7, 
        ref_6.student_id3 as c8, 
        35 as c9, 
        ref_4.student_id2 as c10, 
        ref_3.student_id as c11, 
        ref_3.student_id as c12, 
        ref_7.student_id3 as c13
      from 
        (select  
              ref_5.ttt as c0, 
              ref_7.student_id as c1, 
              ref_10.student_id4 as c2, 
              ref_2.student_id2 as c3, 
              ref_11.student_id3 as c4, 
              ref_6.student_id2 as c5, 
              ref_9.student_id4 as c6, 
              ref_11.student_id2 as c7
            from 
              students as ref_11
            where 17 !=
-- 35005211
 ref_5.xxxxxxxx) as subq_1
      where ref_1.xxxxxxxx ^
-- 394633074
 case when ref_1.ttt AND
-- 1309383303
 subq_1.c1 then ref_5.ttt else ref_5.ttt end
          ))
select  
    coalesce(case when ref_12.c0 ||
-- 395279207
 ref_12.c0 then ref_12.c8 else ref_12.c8 end
        ,
      ref_12.c1) as c0, 
    ref_12.c5 as c1, 
    ref_12.c5 as c2, 
    ref_12.c1 as c3, 
    ref_12.c1 as c4, 
    ref_12.c10 as c5, 
    ref_12.c4 as c6, 
    ref_12.c7 as c7, 
    ref_12.c0 as c8, 
    (select xxxxxxxx from students3)
       as c9, 
    ref_12.c11 as c10, 
    ref_12.c6 as c11, 
    nullif(ref_12.c8,
      ref_12.c4) as c12
  from 
    jennifer_1 as ref_12
  where ref_12.c10 ^
-- 159473059
 VALUES
-- 1242255018
(
      ref_12.c10)
