WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0, 
    (select xxxxxxxx from students3)
       as c1, 
    subq_0.c0 as c2, 
    subq_0.c0 as c3, 
    INTERVAL
-- 1252502349
(
      (select student_id from students)
        ,
      subq_0.c0) as c4, 
    subq_0.c1 as c5, 
    subq_0.c2 as c6, 
    round
-- 836676273
(
      subq_0.c1,
      subq_0.c1) as c7, 
    subq_0.c2 as c8, 
    subq_0.c1 as c9, 
    subq_0.c2 as c10, 
    ADDDATE
-- 646806931
(
      subq_0.c1,
      subq_0.c1) as c11, 
    subq_0.c0 as c12, 
    subq_0.c0 as c13, 
    subq_0.c2 as c14, 
    subq_0.c0 as c15, 
    subq_0.c2 as c16, 
    81 as c17, 
    (select student_id from students)
       as c18, 
    subq_0.c0 as c19, 
    (select student_id from students)
       as c20, 
    subq_0.c0 as c21
  from 
    (select  
          ref_0.student_id2 as c0, 
          ref_1.ttt as c1, 
          ref_2.student_id2 as c2
        from 
          students as ref_0
            inner join students3 as ref_1
              right join students as ref_2
              on ((ref_1.xxxxxxxx <>
-- 1406067367
 ref_1.ttt) 
                  or ((EXISTS (
                      select  
                          ref_2.student_id as c0
                        from 
                          students as ref_3
                        where (1=1))) 
                    and (((1<>1)) 
                      and ((1=1)))))
            on (ref_2.student_id2 is not NULL)
        where EXISTS (
          select  
              ref_2.student_id as c0, 
              ref_2.student_id2 as c1, 
              ref_2.student_id2 as c2, 
              ref_1.student_id4 as c3, 
              15 as c4, 
              ref_1.student_id4 as c5, 
              ref_4.ttt as c6, 
              (select ttt from students3)
                 as c7, 
              ref_2.student_id3 as c8, 
              ref_4.student_id4 as c9, 
              ref_1.ttt as c10, 
              (select student_id2 from students)
                 as c11, 
              ref_0.student_id as c12, 
              (select student_id4 from students3)
                 as c13
            from 
              students3 as ref_4
            where null MOD
-- 1772054180
 ref_1.xxxxxxxx)) as subq_0
  where null <>
-- 1827462271
 (select xxxxxxxx from students3)
      ), 

jennifer_1 AS (select  
    VALUES
-- 1238386917
(
      subq_1.c1) as c0, 
    subq_1.c0 as c1
  from 
    students as ref_5
      inner join students3 as ref_6
          inner join students3 as ref_7
          on (ref_7.student_id4 ^
-- 790104068
 ref_7.ttt)
        inner join (select  
                ref_8.student_id2 as c0, 
                ref_9.ttt as c1, 
                ref_9.student_id4 as c2, 
                25 as c3, 
                ref_9.student_id4 as c4, 
                ref_9.xxxxxxxx as c5
              from 
                students as ref_8
                  left join students3 as ref_9
                  on (ref_8.student_id <>
-- 417672071
 ref_9.ttt)
              where ((1<>1)) 
                and (ref_9.ttt <=
-- 141056561
 ref_9.student_id4)) as subq_1
          left join students as ref_10
            left join students as ref_11
            on (ref_10.student_id2 = ref_11.student_id )
          on (subq_1.c1 =
-- 130901632
 ref_10.student_id)
        on (subq_1.c1 ^
-- 91431327
 subq_1.c1)
      on (ref_7.xxxxxxxx is not NULL)
  where (subq_1.c5 LIKE
-- 700975927
 ref_7.ttt) 
    or ((select ttt from students3)
         is NULL))
select  
    ref_12.c1 as c0, 
    ref_12.c1 as c1, 
    ref_12.c1 as c2, 
    ref_12.c1 as c3, 
    ref_12.c1 as c4
  from 
    jennifer_1 as ref_12
  where ref_12.c1 <>
-- 2126558185
 ref_12.c0
