WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0, 
    subq_0.c0 as c1, 
    case when case when ((1=1)) 
            and ((((select ttt from students3)
                     MOD
-- 1989806367
 (select xxxxxxxx from students3)
                    ) 
                and (subq_0.c1 LIKE
-- 1472576335
 (select ttt from students3)
                    )) 
              and (subq_0.c1 is not NULL)) then null else null end
           ||
-- 1617876982
 null then subq_0.c0 else subq_0.c0 end
       as c2, 
    case when (select xxxxxxxx from students3)
           =
-- 195740084
 null then subq_0.c3 else subq_0.c3 end
       as c3, 
    subq_0.c3 as c4, 
    case when (((null ^
-- 2073785404
 subq_0.c0) 
            or ((1<>1))) 
          and ((select student_id2 from students)
               is NULL)) 
        and ((select xxxxxxxx from students3)
             &&
-- 498777856
 (select ttt from students3)
            ) then 41 else 41 end
       as c5, 
    subq_0.c1 as c6, 
    subq_0.c2 as c7, 
    subq_0.c2 as c8
  from 
    (select  
          ref_1.student_id4 as c0, 
          ref_0.student_id3 as c1, 
          ref_1.student_id4 as c2, 
          ref_0.student_id as c3
        from 
          students as ref_0
            inner join students3 as ref_1
            on (ref_1.xxxxxxxx &
-- 317097467
 ref_1.xxxxxxxx)
        where (1=1)) as subq_0
  where (subq_0.c1 is NULL) 
    and (subq_0.c1 is not NULL)), 

jennifer_1 AS (select  
    ref_2.xxxxxxxx as c0, 
    ref_2.xxxxxxxx as c1, 
    ref_2.student_id4 as c2, 
    ref_2.xxxxxxxx as c3, 
    ref_2.student_id4 as c4, 
    ref_2.student_id4 as c5, 
    ref_2.student_id4 as c6, 
    ref_2.student_id4 as c7, 
    ref_2.xxxxxxxx as c8, 
    ref_2.student_id4 as c9
  from 
    students3 as ref_2
  where case when ref_2.xxxxxxxx ^
-- 2073785404
 case when (select ttt from students3)
               |
-- 586235379
 ref_2.ttt then ref_2.student_id4 else ref_2.student_id4 end
           then ref_2.xxxxxxxx else ref_2.xxxxxxxx end
       <
-- 87755422
 ref_2.xxxxxxxx), 

jennifer_2 AS (select  
    ref_3.xxxxxxxx as c0, 
    ref_3.ttt as c1, 
    ref_3.xxxxxxxx as c2, 
    ref_3.ttt as c3, 
    ref_3.xxxxxxxx as c4, 
    ref_3.xxxxxxxx as c5
  from 
    students3 as ref_3
  where ref_3.xxxxxxxx &
-- 317097467
 (select xxxxxxxx from students3)
      ), 

jennifer_3 AS (select  
    subq_2.c0 as c0, 
    subq_2.c0 as c1, 
    subq_2.c0 as c2, 
    subq_2.c0 as c3, 
    nullif(subq_2.c0,
      subq_2.c0) as c4, 
    62 as c5, 
    subq_2.c0 as c6, 
    subq_2.c0 as c7, 
    subq_2.c0 as c8, 
    subq_2.c0 as c9, 
    subq_2.c0 as c10, 
    subq_2.c0 as c11, 
    subq_2.c0 as c12, 
    subq_2.c0 as c13
  from 
    (select  
          subq_1.c1 as c0
        from 
          (select  
                ref_4.ttt as c0, 
                ref_4.student_id4 as c1
              from 
                students3 as ref_4
              where (ref_4.xxxxxxxx <
-- 654887343
 ref_4.student_id4) 
                and (EXISTS (
                  select  
                      ref_4.student_id4 as c0, 
                      ref_5.student_id4 as c1, 
                      ref_5.ttt as c2, 
                      ref_5.xxxxxxxx as c3, 
                      ref_4.xxxxxxxx as c4
                    from 
                      students3 as ref_5
                    where null ||
-- 114760235
 ref_5.ttt))) as subq_1
        where ((select xxxxxxxx from students3)
               &
-- 317097467
 null) 
          or ((select ttt from students3)
               is NULL)) as subq_2
  where 55 is not NULL)
select  
    subq_3.c6 as c0, 
    subq_3.c3 as c1, 
    (select student_id from students)
       as c2, 
    ltrim
-- 1109171275
(
      subq_3.c2) as c3, 
    subq_3.c5 as c4, 
    subq_3.c6 as c5
  from 
    (select  
          ref_7.xxxxxxxx as c0, 
          ref_7.ttt as c1, 
          ref_6.student_id3 as c2, 
          ref_6.student_id2 as c3, 
          ref_8.c1 as c4, 
          ref_8.c2 as c5, 
          ref_8.c4 as c6, 
          VALUES
-- 1777322269
(
            ref_7.ttt) as c7, 
          ref_8.c2 as c8, 
          ref_8.c3 as c9, 
          ref_8.c8 as c10, 
          ref_8.c1 as c11, 
          ref_7.xxxxxxxx as c12, 
          ref_8.c3 as c13, 
          ref_7.student_id4 as c14, 
          left
-- 1535321496
(
            ref_7.student_id4,
            ref_8.c4) as c15, 
          ref_8.c5 as c16
        from 
          students as ref_6
              right join students3 as ref_7
              on (ref_6.student_id2 <>
-- 1876855542
 ref_7.student_id4)
            left join jennifer_1 as ref_8
            on (ref_8.c7 <
-- 6939507
 ref_8.c3)
        where ref_8.c7 <
-- 6939507
 ref_8.c1) as subq_3
  where EXISTS (
    select  
        subq_3.c3 as c0, 
        subq_3.c15 as c1, 
        subq_3.c5 as c2, 
        subq_3.c13 as c3, 
        subq_3.c11 as c4
      from 
        (select  
              (select student_id4 from students3)
                 as c0
            from 
              jennifer_1 as ref_9
            where (EXISTS (
                select  
                    subq_3.c5 as c0, 
                    ref_10.c13 as c1, 
                    (select ttt from students3)
                       as c2, 
                    (select xxxxxxxx from students3)
                       as c3, 
                    ref_9.c0 as c4, 
                    subq_3.c13 as c5, 
                    ref_10.c1 as c6, 
                    ref_9.c2 as c7, 
                    ref_10.c2 as c8, 
                    ref_9.c7 as c9
                  from 
                    jennifer_3 as ref_10
                  where (select student_id3 from students)
                       is not NULL)) 
              and (subq_3.c6 is not NULL)) as subq_4
      where subq_3.c7 =
-- 1335939811
 subq_3.c9)
