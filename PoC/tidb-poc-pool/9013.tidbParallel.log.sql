WITH 
jennifer_0 AS (select  
    case when (1<>1) then subq_0.c1 else subq_0.c1 end
       as c0
  from 
    (select  
          ref_0.student_id4 as c0, 
          (select student_id from students)
             as c1, 
          (select student_id2 from students)
             as c2, 
          ref_0.student_id4 as c3, 
          ref_0.xxxxxxxx as c4, 
          16 as c5, 
          (select xxxxxxxx from students3)
             as c6, 
          ref_0.xxxxxxxx as c7, 
          ref_0.student_id4 as c8, 
          ref_0.xxxxxxxx as c9, 
          ref_0.ttt as c10, 
          ref_0.student_id4 as c11, 
          ref_0.student_id4 as c12
        from 
          students3 as ref_0
        where (select student_id from students)
             is not NULL) as subq_0
  where subq_0.c7 is not NULL)
select  
    subq_1.c8 as c0, 
    ref_1.ttt as c1
  from 
    students3 as ref_1
          left join students3 as ref_2
          on (ref_2.xxxxxxxx ||
-- 69929843
 ref_1.student_id4)
        right join (select  
              ref_3.student_id4 as c0, 
              ref_3.ttt as c1, 
              ref_3.student_id4 as c2, 
              ref_3.ttt as c3, 
              ref_3.xxxxxxxx as c4, 
              ref_3.xxxxxxxx as c5, 
              ref_3.xxxxxxxx as c6, 
              55 as c7, 
              ref_3.xxxxxxxx as c8, 
              ref_3.xxxxxxxx as c9, 
              ref_3.xxxxxxxx as c10, 
              ref_3.xxxxxxxx as c11
            from 
              students3 as ref_3
            where ref_3.xxxxxxxx >
-- 37100227
 ref_3.xxxxxxxx) as subq_1
        on (ref_1.xxxxxxxx is NULL)
      left join students3 as ref_4
          inner join students as ref_5
          on (ref_4.student_id4 = ref_5.student_id )
        inner join students3 as ref_6
        on (ref_5.student_id3 = ref_6.student_id4 )
      on (ref_4.ttt ||
-- 556655069
 subq_1.c8)
  where (subq_1.c3 OR
-- 109672009
 VALUES
-- 1499328347
(
        ref_4.ttt)) 
    or (ref_1.xxxxxxxx /
-- 338853646
 ref_5.student_id3)
