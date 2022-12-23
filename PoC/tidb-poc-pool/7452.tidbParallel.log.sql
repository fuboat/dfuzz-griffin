WITH 
jennifer_0 AS (select  
    ref_0.student_id as c0
  from 
    students as ref_0
      inner join (select  
            ref_1.xxxxxxxx as c0
          from 
            students3 as ref_1
          where ref_1.student_id4 ^
-- 40610537
 (select student_id from students)
              ) as subq_0
      on (ref_0.student_id is not NULL)
  where subq_0.c0 |
-- 1215828993
 subq_0.c0), 

jennifer_1 AS (select  
    subq_1.c0 as c0, 
    subq_1.c2 as c1, 
    subq_1.c2 as c2
  from 
    (select  
          ref_2.student_id as c0, 
          ref_2.student_id3 as c1, 
          ref_2.student_id as c2, 
          ref_2.student_id3 as c3
        from 
          students as ref_2
        where ref_2.student_id /
-- 2103318776
 (select xxxxxxxx from students3)
            ) as subq_1
  where coalesce(subq_1.c1,
      subq_1.c1) <>
-- 1069755936
 subq_1.c0), 

jennifer_2 AS (select  
    ref_3.xxxxxxxx as c0, 
    ref_3.student_id4 as c1, 
    81 as c2
  from 
    students3 as ref_3
  where (1=1)), 

jennifer_3 AS (select  
    ref_6.student_id2 as c0, 
    subq_2.c4 as c1, 
    ref_4.student_id3 as c2, 
    71 as c3
  from 
    students as ref_4
        inner join (select  
              ref_5.xxxxxxxx as c0, 
              ref_5.student_id4 as c1, 
              ref_5.ttt as c2, 
              ref_5.student_id4 as c3, 
              ref_5.xxxxxxxx as c4, 
              ref_5.ttt as c5, 
              (select xxxxxxxx from students3)
                 as c6, 
              ref_5.student_id4 as c7
            from 
              students3 as ref_5
            where ref_5.student_id4 >=
-- 1908518808
 ref_5.ttt) as subq_2
        on ((1<>1))
      left join students as ref_6
        inner join students as ref_7
        on (ref_6.student_id AND
-- 861543921
 null)
      on (ref_4.student_id3 = ref_6.student_id )
  where (VALUES
-- 311524657
(
        subq_2.c6) !=
-- 1315634022
 subq_2.c0) 
    or (ref_7.student_id2 >=
-- 1781999754
 subq_2.c4))
select  
    subq_3.c0 as c0, 
    subq_3.c0 as c1, 
    subq_3.c1 as c2, 
    subq_3.c1 as c3, 
    subq_3.c0 as c4, 
    subq_3.c1 as c5
  from 
    (select  
          ref_10.c0 as c0, 
          ref_10.c2 as c1, 
          ref_9.c2 as c2
        from 
          students3 as ref_8
              inner join jennifer_2 as ref_9
              on ((ref_9.c0 %
-- 1100661313
 ref_8.xxxxxxxx) 
                  or (ref_9.c1 OR
-- 309198987
 ref_9.c0))
            inner join jennifer_3 as ref_10
              inner join students3 as ref_11
              on (ref_10.c3 = ref_11.student_id4 )
            on (ref_11.ttt ^
-- 1388391521
 ref_8.xxxxxxxx)
        where ref_8.ttt >
-- 524688209
 ref_11.student_id4) as subq_3
  where concat
-- 1504049676
(
      subq_3.c2,
      case when coalesce(null,
            null) >
-- 1520223205
 (select ttt from students3)
             then (select ttt from students3)
           else (select ttt from students3)
           end
        ) OR
-- 1251300606
 subq_3.c2
