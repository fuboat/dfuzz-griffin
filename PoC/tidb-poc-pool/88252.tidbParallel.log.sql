WITH 
jennifer_0 AS (select  
    ref_2.student_id4 as c0, 
    (select xxxxxxxx from students3)
       as c1, 
    VALUES
-- 1439046852
(
      ref_2.ttt) as c2, 
    ref_1.xxxxxxxx as c3
  from 
    (select  
              (select xxxxxxxx from students3)
                 as c0, 
              ref_0.student_id2 as c1, 
              ref_0.student_id2 as c2
            from 
              students as ref_0
            where ref_0.student_id2 MOD
-- 1392042210
 (select xxxxxxxx from students3)
                ) as subq_0
        left join students3 as ref_1
        on ((((1<>1)) 
              and (ref_1.xxxxxxxx <>
-- 270683403
 (select ttt from students3)
                  )) 
            and (ref_1.ttt /
-- 1307347180
 ref_1.student_id4))
      left join students3 as ref_2
      on ((select student_id4 from students3)
             >=
-- 778070285
 ref_1.ttt)
  where ((LOG
-- 227452352
(
          ref_1.ttt,
          ref_2.student_id4) XOR
-- 1022450290
 subq_0.c0) 
      and ((subq_0.c2 >
-- 2093655353
 ref_2.xxxxxxxx) 
        and (ref_2.ttt is not NULL))) 
    or (ref_2.xxxxxxxx >
-- 605419535
 case when ref_2.ttt >=
-- 2114168275
 subq_0.c1 then subq_0.c1 else subq_0.c1 end
        )), 

jennifer_1 AS (select  
    subq_1.c0 as c0, 
    subq_1.c0 as c1, 
    subq_1.c0 as c2, 
    case when subq_1.c0 LIKE
-- 842217685
 subq_1.c0 then subq_1.c0 else subq_1.c0 end
       as c3, 
    subq_1.c0 as c4, 
    case when (select student_id4 from students3)
           !=
-- 990784207
 subq_1.c0 then subq_1.c0 else subq_1.c0 end
       as c5, 
    subq_1.c0 as c6, 
    subq_1.c0 as c7, 
    case when (EXISTS (
          select  
              ref_5.student_id as c0, 
              98 as c1
            from 
              students as ref_5
            where (subq_1.c0 AND
-- 1661625565
 (select xxxxxxxx from students3)
                  ) 
              or (ref_5.student_id2 /
-- 1490865220
 null))) 
        or (subq_1.c0 OR
-- 1711670882
 (select xxxxxxxx from students3)
            ) then subq_1.c0 else subq_1.c0 end
       as c8, 
    subq_1.c0 as c9, 
    subq_1.c0 as c10, 
    subq_1.c0 as c11, 
    (select student_id3 from students)
       as c12, 
    subq_1.c0 as c13, 
    subq_1.c0 as c14, 
    subq_1.c0 as c15, 
    subq_1.c0 as c16, 
    subq_1.c0 as c17, 
    subq_1.c0 as c18, 
    subq_1.c0 as c19, 
    subq_1.c0 as c20, 
    subq_1.c0 as c21, 
    subq_1.c0 as c22, 
    subq_1.c0 as c23, 
    (select student_id4 from students3)
       as c24, 
    subq_1.c0 as c25, 
    subq_1.c0 as c26
  from 
    (select  
          ref_4.ttt as c0
        from 
          students3 as ref_3
            inner join students3 as ref_4
            on (ref_3.student_id4 = ref_4.student_id4 )
        where ((1<>1)) 
          or (ref_3.xxxxxxxx !=
-- 650376838
 ref_4.xxxxxxxx)) as subq_1
  where (subq_1.c0 =
-- 1470976763
 subq_1.c0) 
    or (null &&
-- 1470490118
 (select student_id from students)
        )), 

jennifer_2 AS (select  
    nullif(ref_6.student_id4,
      ref_6.student_id4) as c0, 
    ref_6.student_id4 as c1, 
    ref_6.student_id4 as c2, 
    ref_6.xxxxxxxx as c3, 
    ref_6.ttt as c4, 
    ref_6.xxxxxxxx as c5
  from 
    students3 as ref_6
  where ref_6.ttt LIKE
-- 2112778398
 (select xxxxxxxx from students3)
      )
select  
    ref_8.xxxxxxxx as c0, 
    case when case when (((((1=1)) 
                  or ((select ttt from students3)
                       is not NULL)) 
                or (ref_8.student_id4 =
-- 1948223782
 ref_7.c0)) 
              and ((1<>1))) 
            and (ref_10.c1 %
-- 240094112
 ref_10.c4) then ref_10.c1 else ref_10.c1 end
           OR
-- 212993805
 ref_7.c3 then ref_9.c3 else ref_9.c3 end
       as c1, 
    ref_10.c3 as c2, 
    (select student_id4 from students3)
       as c3, 
    ref_7.c0 as c4, 
    ref_10.c2 as c5, 
    TIMEDIFF
-- 1831430683
(
      ref_8.ttt,
      ref_10.c5) as c6
  from 
    jennifer_0 as ref_7
      inner join students3 as ref_8
          inner join jennifer_0 as ref_9
          on ((select ttt from students3)
                 =
-- 1470976763
 ref_8.ttt)
        left join jennifer_2 as ref_10
        on (ref_9.c3 = ref_10.c3 )
      on ((ref_7.c1 is NULL) 
          and (((1<>1)) 
            or (ref_10.c2 &&
-- 79854224
 ref_7.c2)))
  where (ref_7.c1 ||
-- 784127156
 ref_10.c5) 
    and (null XOR
-- 1571667694
 ref_7.c0)
