WITH 
jennifer_0 AS (select  
    case when (ref_0.student_id4 is not NULL) 
        and (ref_0.student_id4 is NULL) then ref_0.ttt else ref_0.ttt end
       as c0, 
    ref_0.ttt as c1, 
    ref_0.ttt as c2, 
    85 as c3, 
    ref_0.student_id4 as c4, 
    ref_0.ttt as c5, 
    ref_0.student_id4 as c6, 
    (select student_id2 from students)
       as c7, 
    ref_0.ttt as c8, 
    ref_0.ttt as c9, 
    ref_0.ttt as c10
  from 
    students3 as ref_0
  where (1=1)), 

jennifer_1 AS (select  
    ref_1.student_id as c0, 
    ref_1.student_id as c1, 
    ref_1.student_id2 as c2
  from 
    students as ref_1
  where (select ttt from students3)
       &
-- 2001100545
 ref_1.student_id), 

jennifer_2 AS (select  
    (select ttt from students3)
       as c0, 
    ref_2.student_id4 as c1, 
    19 as c2, 
    (select xxxxxxxx from students3)
       as c3, 
    subq_0.c1 as c4, 
    ref_2.xxxxxxxx as c5, 
    ref_2.student_id4 as c6, 
    ref_2.xxxxxxxx as c7, 
    case when (((1<>1)) 
          and (EXISTS (
            select  
                ref_5.xxxxxxxx as c0, 
                subq_0.c1 as c1, 
                ref_2.student_id4 as c2, 
                (select student_id2 from students)
                   as c3, 
                subq_0.c1 as c4, 
                ref_2.student_id4 as c5, 
                ref_2.ttt as c6
              from 
                students3 as ref_5
              where (1=1)))) 
        and (ref_2.student_id4 ||
-- 74552805
 ref_2.student_id4) then DATE
-- 1101533292
(
        subq_0.c1) else DATE
-- 1101533292
(
        subq_0.c1) end
       as c8, 
    ref_2.student_id4 as c9, 
    subq_0.c0 as c10, 
    subq_0.c0 as c11, 
    ref_2.ttt as c12, 
    md5
-- 489509185
(
      subq_0.c1) as c13
  from 
    students3 as ref_2
      left join (select  
            ref_3.ttt as c0, 
            ref_3.ttt as c1
          from 
            students3 as ref_3
          where EXISTS (
            select  
                ref_4.xxxxxxxx as c0, 
                ref_3.xxxxxxxx as c1
              from 
                students3 as ref_4
              where ref_4.student_id4 XOR
-- 993967637
 ref_3.xxxxxxxx)) as subq_0
      on (ref_2.student_id4 ||
-- 74552805
 ref_2.student_id4)
  where subq_0.c0 is NULL)
select  
    ref_7.c10 as c0, 
    nullif(subq_1.c0,
      ref_7.c9) as c1
  from 
    (select  
              ref_6.c9 as c0, 
              ref_6.c6 as c1, 
              ref_6.c1 as c2, 
              ref_6.c6 as c3, 
              ref_6.c2 as c4, 
              ref_6.c6 as c5, 
              (select student_id2 from students)
                 as c6, 
              ref_6.c9 as c7, 
              (select student_id2 from students)
                 as c8, 
              ref_6.c5 as c9, 
              ref_6.c7 as c10
            from 
              jennifer_2 as ref_6
            where ref_6.c7 OR
-- 1788014412
 ref_6.c0) as subq_1
        right join jennifer_2 as ref_7
          inner join jennifer_2 as ref_8
          on (ref_7.c12 &&
-- 1892066601
 ref_8.c12)
        on (subq_1.c10 = ref_7.c3 )
      right join (select  
            ref_10.c7 as c0, 
            ref_9.c2 as c1
          from 
            jennifer_1 as ref_9
              left join jennifer_0 as ref_10
              on ((((1<>1)) 
                    and ((ref_10.c4 /
-- 653468858
 ref_10.c8) 
                      and ((1=1)))) 
                  and ((select student_id4 from students3)
                       =
-- 1335939811
 ref_9.c0))
          where ((1=1)) 
            or (ref_10.c3 &&
-- 270744729
 ref_9.c2)) as subq_2
      on (ref_7.c5 MOD
-- 2016764524
 subq_1.c5)
  where ref_7.c4 =
-- 1469262009
 VALUES
-- 6555366
(
      ref_8.c5)
