WITH 
jennifer_0 AS (select  
    subq_0.c3 as c0, 
    subq_0.c5 as c1, 
    JSON_OBJECT
-- 1750159999
(
      subq_0.c4,
      subq_0.c3) as c2, 
    subq_0.c2 as c3
  from 
    (select  
          ref_0.student_id4 as c0, 
          ref_0.xxxxxxxx as c1, 
          ref_0.ttt as c2, 
          ref_0.student_id4 as c3, 
          ref_0.xxxxxxxx as c4, 
          ref_0.ttt as c5, 
          ref_0.student_id4 as c6
        from 
          students3 as ref_0
        where ref_0.student_id4 ||
-- 672032919
 ref_0.xxxxxxxx) as subq_0
  where subq_0.c3 &&
-- 2114738097
 subq_0.c6), 

jennifer_1 AS (select  
    ref_4.student_id3 as c0, 
    ref_1.student_id as c1, 
    ref_2.student_id3 as c2, 
    ADDTIME
-- 590335821
(
      subq_1.c2,
      null) as c3, 
    ref_2.student_id3 as c4
  from 
    students as ref_1
      inner join students as ref_2
          inner join students as ref_3
            inner join students as ref_4
            on (ref_3.student_id = ref_4.student_id )
          on ((ref_2.student_id |
-- 488663950
 ref_2.student_id2) 
              and (ref_3.student_id3 OR
-- 970925433
 (select xxxxxxxx from students3)
                  ))
        right join (select  
              ref_5.student_id4 as c0, 
              ref_5.ttt as c1, 
              ref_5.xxxxxxxx as c2, 
              ref_5.student_id4 as c3
            from 
              students3 as ref_5
            where (select xxxxxxxx from students3)
                 &
-- 317097467
 (select xxxxxxxx from students3)
                ) as subq_1
        on (ref_4.student_id2 %
-- 149798315
 subq_1.c1)
      on (ref_3.student_id2 is not NULL)
  where subq_1.c1 <
-- 480298490
 ref_4.student_id), 

jennifer_2 AS (select  
    ref_6.ttt as c0, 
    ref_6.student_id4 as c1
  from 
    students3 as ref_6
  where ref_6.xxxxxxxx /
-- 1351797369
 ref_6.xxxxxxxx), 

jennifer_3 AS (select  
    subq_2.c3 as c0, 
    subq_2.c0 as c1, 
    subq_2.c2 as c2, 
    coalesce(subq_2.c1,
      subq_2.c1) as c3, 
    (select student_id from students)
       as c4, 
    subq_2.c0 as c5, 
    power
-- 2078549373
(
      coalesce(nullif((select xxxxxxxx from students3)
            ,
          (select xxxxxxxx from students3)
            ),
        null),
      subq_2.c2) as c6
  from 
    (select  
          (select student_id2 from students)
             as c0, 
          ref_7.ttt as c1, 
          ref_7.student_id4 as c2, 
          ref_7.student_id4 as c3, 
          ref_7.student_id4 as c4
        from 
          students3 as ref_7
        where nullif((select ttt from students3)
              ,
            ref_7.ttt) MOD
-- 1941690360
 ref_7.ttt) as subq_2
  where EXISTS (
    select  
        subq_2.c2 as c0, 
        (select xxxxxxxx from students3)
           as c1, 
        7 as c2, 
        ref_8.student_id3 as c3, 
        subq_2.c2 as c4, 
        (select student_id2 from students)
           as c5, 
        ref_9.ttt as c6, 
        subq_2.c4 as c7, 
        (select student_id2 from students)
           as c8, 
        case when 43 |
-- 435889744
 (select ttt from students3)
               then 12 else 12 end
           as c9, 
        ref_8.student_id3 as c10, 
        ref_9.ttt as c11, 
        ref_9.ttt as c12, 
        subq_2.c1 as c13, 
        subq_2.c4 as c14, 
        ref_9.ttt as c15, 
        ref_8.student_id3 as c16, 
        ref_9.ttt as c17, 
        subq_2.c1 as c18, 
        (select xxxxxxxx from students3)
           as c19, 
        subq_2.c2 as c20, 
        ref_9.student_id4 as c21, 
        ref_8.student_id2 as c22, 
        ref_8.student_id3 as c23, 
        ref_8.student_id as c24, 
        ref_8.student_id as c25, 
        ref_9.ttt as c26, 
        ref_9.xxxxxxxx as c27, 
        ref_8.student_id as c28, 
        ref_8.student_id2 as c29, 
        11 as c30, 
        subq_2.c2 as c31, 
        (select xxxxxxxx from students3)
           as c32, 
        nullif(subq_2.c3,
          ref_9.student_id4) as c33
      from 
        students as ref_8
          right join students3 as ref_9
          on (ref_9.ttt is NULL)
      where ((1<>1)) 
        and (((ref_9.xxxxxxxx OR
-- 873524566
 subq_2.c1) 
            or (ref_9.ttt |
-- 1985433483
 ref_9.xxxxxxxx)) 
          or ((ref_9.xxxxxxxx <
-- 1450573622
 subq_2.c1) 
            or ((ref_9.xxxxxxxx OR
-- 1745790417
 ref_9.student_id4) 
              and ((ref_8.student_id3 %
-- 412776091
 ref_8.student_id) 
                or ((ref_9.xxxxxxxx <>
-- 1065103348
 subq_2.c1) 
                  and (ref_9.xxxxxxxx *
-- 350322227
 ref_9.xxxxxxxx))))))))
select  
    subq_3.c0 as c0, 
    subq_3.c5 as c1, 
    subq_3.c4 as c2, 
    55 as c3, 
    subq_3.c4 as c4, 
    subq_3.c5 as c5
  from 
    (select  
          12 as c0, 
          ref_13.c3 as c1, 
          ref_12.ttt as c2, 
          ref_11.c0 as c3, 
          ref_12.student_id4 as c4, 
          ref_11.c6 as c5, 
          ref_10.c0 as c6
        from 
          jennifer_1 as ref_10
              inner join jennifer_3 as ref_11
                inner join students3 as ref_12
                on (ref_11.c3 <=
-- 1569229320
 ref_12.student_id4)
              on (ref_10.c0 = ref_11.c0 )
            left join jennifer_3 as ref_13
            on (ref_12.xxxxxxxx = ref_13.c6 )
        where ref_11.c6 |
-- 1959343768
 ref_10.c3) as subq_3
  where PERIOD_DIFF
-- 188800835
(
      md5
-- 500786664
(
        subq_3.c4),
      VALUES
-- 103827878
(
        subq_3.c1)) OR
-- 873524566
 subq_3.c1
