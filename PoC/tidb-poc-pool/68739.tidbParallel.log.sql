WITH 
jennifer_0 AS (select  
    subq_0.c2 as c0, 
    subq_0.c3 as c1, 
    subq_0.c2 as c2, 
    subq_0.c2 as c3, 
    subq_0.c0 as c4
  from 
    (select  
          ref_0.ttt as c0, 
          ref_4.student_id2 as c1, 
          ref_3.student_id2 as c2, 
          ref_0.student_id4 as c3
        from 
          students3 as ref_0
              right join students3 as ref_1
                  left join students3 as ref_2
                  on (ref_1.ttt = ref_2.ttt )
                right join students as ref_3
                on (ref_2.student_id4 = ref_3.student_id )
              on (ref_3.student_id2 LIKE
-- 1889566660
 ref_2.ttt)
            inner join students as ref_4
            on (ref_2.student_id4 = ref_4.student_id )
        where (select xxxxxxxx from students3)
             XOR
-- 2115305686
 ref_1.xxxxxxxx) as subq_0
  where subq_0.c0 OR
-- 2080600169
 VALUES
-- 233268121
(
      subq_0.c2)), 

jennifer_1 AS (select  
    nullif(subq_2.c4,
      subq_2.c6) as c0, 
    subq_2.c6 as c1, 
    greatest
-- 744833303
(
      nullif(subq_2.c2,
        case when (1<>1) then subq_2.c0 else subq_2.c0 end
          ),
      (select ttt from students3)
        ) as c2, 
    subq_2.c1 as c3, 
    subq_2.c3 as c4, 
    subq_2.c6 as c5, 
    subq_2.c4 as c6, 
    subq_2.c5 as c7, 
    subq_2.c0 as c8
  from 
    (select  
          subq_1.c7 as c0, 
          subq_1.c8 as c1, 
          subq_1.c2 as c2, 
          subq_1.c5 as c3, 
          subq_1.c1 as c4, 
          (select student_id3 from students)
             as c5, 
          subq_1.c7 as c6
        from 
          (select  
                39 as c0, 
                ref_5.student_id2 as c1, 
                100 as c2, 
                ref_5.student_id2 as c3, 
                ref_5.student_id2 as c4, 
                ref_5.student_id2 as c5, 
                ref_5.student_id2 as c6, 
                (select student_id2 from students)
                   as c7, 
                21 as c8, 
                99 as c9, 
                ref_5.student_id3 as c10, 
                40 as c11
              from 
                students as ref_5
              where null =
-- 812227480
 null) as subq_1
        where ((select ttt from students3)
               %
-- 544925281
 (select xxxxxxxx from students3)
              ) 
          and (null /
-- 517681212
 (select ttt from students3)
              )) as subq_2
  where null =
-- 1513292431
 subq_2.c3), 

jennifer_2 AS (select  
    ref_6.xxxxxxxx as c0, 
    ref_6.ttt as c1, 
    ref_6.ttt as c2, 
    ref_6.student_id4 as c3
  from 
    students3 as ref_6
  where ref_6.ttt AND
-- 1522597843
 ref_6.xxxxxxxx)
select  
    subq_3.c2 as c0, 
    subq_3.c1 as c1, 
    (select xxxxxxxx from students3)
       as c2, 
    subq_3.c1 as c3, 
    subq_3.c2 as c4, 
    74 as c5, 
    subq_3.c1 as c6
  from 
    (select  
          ref_7.c2 as c0, 
          ref_7.c1 as c1, 
          ref_7.c2 as c2
        from 
          jennifer_0 as ref_7
        where ref_7.c4 >
-- 2063987369
 null) as subq_3
  where RANDOM_BYTES
-- 510302457
(
      case when subq_3.c2 >
-- 797639989
 (select ttt from students3)
             then JSON_MERGE
-- 2083521809
(
          subq_3.c2,
          null) else JSON_MERGE
-- 2083521809
(
          subq_3.c2,
          null) end
        ) XOR
-- 2115305686
 null
