WITH 
jennifer_0 AS (select  
    ref_0.xxxxxxxx as c0, 
    ref_0.student_id4 as c1, 
    ref_0.xxxxxxxx as c2
  from 
    students3 as ref_0
  where ref_0.ttt is NULL), 

jennifer_1 AS (select  
    ref_1.ttt as c0, 
    ref_1.ttt as c1, 
    ref_2.ttt as c2, 
    GREATEST
-- 1824700010
(
      (select xxxxxxxx from students3)
        ,
      ref_1.xxxxxxxx) as c3, 
    81 as c4, 
    coalesce(subq_0.c0,
      subq_0.c0) as c5, 
    subq_0.c2 as c6
  from 
    students3 as ref_1
        inner join students3 as ref_2
        on (ref_1.student_id4 = ref_2.student_id4 )
      left join (select  
            ref_3.ttt as c0, 
            ref_3.xxxxxxxx as c1, 
            (select student_id from students)
               as c2
          from 
            students3 as ref_3
          where ref_3.ttt >
-- 1197352298
 ref_3.xxxxxxxx) as subq_0
      on ((ref_1.ttt XOR
-- 2137100237
 ref_1.xxxxxxxx) 
          and (ref_1.ttt >=
-- 213801961
 ref_1.ttt))
  where subq_0.c0 LIKE
-- 1974806403
 nullif(subq_0.c0,
      VALUES
-- 168420696
(
        ref_2.ttt))), 

jennifer_2 AS (select  
    (select xxxxxxxx from students3)
       as c0, 
    ref_4.student_id2 as c1, 
    ref_4.student_id3 as c2, 
    ref_4.student_id2 as c3, 
    ref_4.student_id as c4, 
    ref_4.student_id3 as c5
  from 
    students as ref_4
  where WEEK
-- 395738724
(
      nullif(null,
        case when ref_4.student_id %
-- 149798315
 null then null else null end
          ),
      (select ttt from students3)
        ) /
-- 841148365
 case when JSON_LENGTH
-- 1844967250
(
          (select xxxxxxxx from students3)
            ,
          null) OR
-- 826047641
 ref_4.student_id2 then (select ttt from students3)
         else (select ttt from students3)
         end
      )
select  
    (select student_id4 from students3)
       as c0, 
    subq_1.c2 as c1, 
    subq_1.c0 as c2, 
    73 as c3, 
    subq_1.c5 as c4, 
    subq_1.c8 as c5, 
    subq_1.c1 as c6, 
    subq_1.c6 as c7, 
    (select ttt from students3)
       as c8, 
    subq_1.c6 as c9, 
    subq_1.c0 as c10, 
    (select xxxxxxxx from students3)
       as c11, 
    subq_1.c0 as c12, 
    subq_1.c4 as c13, 
    subq_1.c0 as c14, 
    (select xxxxxxxx from students3)
       as c15, 
    subq_1.c10 as c16, 
    subq_1.c4 as c17, 
    subq_1.c7 as c18
  from 
    (select  
          ref_5.c4 as c0, 
          ref_5.c4 as c1, 
          ref_5.c0 as c2, 
          ref_5.c2 as c3, 
          ref_5.c3 as c4, 
          ref_5.c0 as c5, 
          ref_5.c0 as c6, 
          ref_5.c2 as c7, 
          ref_5.c6 as c8, 
          ref_5.c1 as c9, 
          ref_5.c5 as c10
        from 
          jennifer_1 as ref_5
        where ref_5.c3 !=
-- 1315634022
 nullif(ref_5.c3,
            ref_5.c3)) as subq_1
  where subq_1.c5 is NULL
