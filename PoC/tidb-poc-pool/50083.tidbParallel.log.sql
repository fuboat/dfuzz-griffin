WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0, 
    (select student_id4 from students3)
       as c1, 
    subq_0.c0 as c2, 
    subq_0.c1 as c3, 
    6 as c4, 
    subq_0.c1 as c5, 
    subq_0.c1 as c6, 
    subq_0.c1 as c7, 
    subq_0.c0 as c8
  from 
    (select  
          ref_0.student_id3 as c0, 
          ref_0.student_id as c1
        from 
          students as ref_0
        where ref_0.student_id3 is not NULL) as subq_0
  where subq_0.c0 %
-- 1164820174
 BENCHMARK
-- 247335017
(
      subq_0.c1,
      subq_0.c1)), 

jennifer_1 AS (select  
    ref_4.xxxxxxxx as c0, 
    case when ref_4.student_id4 &
-- 971042974
 subq_1.c0 then ref_2.student_id2 else ref_2.student_id2 end
       as c1, 
    nullif(ref_4.xxxxxxxx,
      VALUES
-- 1398253831
(
        ref_1.ttt)) as c2, 
    subq_1.c1 as c3, 
    ref_2.student_id3 as c4, 
    ref_1.ttt as c5, 
    ref_3.student_id2 as c6, 
    ref_1.ttt as c7, 
    case when ref_4.xxxxxxxx is not NULL then ref_2.student_id2 else ref_2.student_id2 end
       as c8, 
    (select student_id3 from students)
       as c9
  from 
    students3 as ref_1
          left join students as ref_2
            left join students as ref_3
            on ((1=1))
          on (ref_3.student_id2 &&
-- 376814809
 ref_1.xxxxxxxx)
        left join students3 as ref_4
          inner join students as ref_5
          on (ref_4.xxxxxxxx OR
-- 1501151446
 ref_4.xxxxxxxx)
        on (null <
-- 1993184210
 ref_5.student_id3)
      right join (select  
            ref_7.xxxxxxxx as c0, 
            ref_6.ttt as c1
          from 
            students3 as ref_6
              inner join students3 as ref_7
              on (ref_7.xxxxxxxx !=
-- 297569780
 null)
          where ref_7.student_id4 MOD
-- 22438616
 ref_7.ttt) as subq_1
      on ((1=1))
  where ref_4.ttt <>
-- 80083088
 subq_1.c0)
select  
    subq_2.c1 as c0, 
    17 as c1, 
    subq_2.c2 as c2, 
    subq_2.c1 as c3, 
    (select student_id4 from students3)
       as c4, 
    subq_2.c1 as c5, 
    subq_2.c1 as c6, 
    subq_2.c0 as c7, 
    subq_2.c2 as c8, 
    subq_2.c1 as c9, 
    subq_2.c2 as c10, 
    subq_2.c2 as c11, 
    subq_2.c0 as c12, 
    subq_2.c0 as c13, 
    subq_2.c0 as c14
  from 
    (select  
          ref_11.c6 as c0, 
          coalesce(ref_11.c8,
            ref_9.student_id3) as c1, 
          ref_8.student_id3 as c2
        from 
          students as ref_8
            left join students as ref_9
              inner join students as ref_10
                left join jennifer_1 as ref_11
                on ((1=1))
              on (ref_11.c7 |
-- 1583176316
 ref_11.c2)
            on (ref_8.student_id3 = ref_9.student_id )
        where ((1=1)) 
          and (ref_11.c3 >=
-- 1704783593
 ref_11.c0)) as subq_2
  where ((select ttt from students3)
         <
-- 1993184210
 subq_2.c1) 
    and (ABS
-- 16980204
(
        nullif((select ttt from students3)
            ,
          CONCAT
-- 1059418525
(
            (select xxxxxxxx from students3)
              ,
            subq_2.c1))) >
-- 191983739
 (select ttt from students3)
        )
