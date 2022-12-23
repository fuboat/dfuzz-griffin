select  
  subq_0.c5 as c0, 
  subq_0.c1 as c1, 
  24 as c2, 
  subq_0.c6 as c3
from 
  (select  
          ref_0.student_id3 as c0, 
          ref_0.student_id as c1, 
          ref_0.student_id as c2, 
          ref_0.student_id as c3, 
          (select student_id2 from students)
             as c4, 
          ref_0.student_id3 as c5, 
          ref_0.student_id2 as c6, 
          ref_0.student_id2 as c7, 
          ref_0.student_id2 as c8, 
          case when ref_0.student_id is NULL then ref_0.student_id3 else ref_0.student_id3 end
             as c9, 
          ref_0.student_id as c10
        from 
          students as ref_0
        where (1<>1)) as subq_0
    right join (select  
          ref_2.student_id4 as c0, 
          ref_1.student_id2 as c1, 
          ref_2.xxxxxxxx as c2
        from 
          students as ref_1
            right join students3 as ref_2
            on (17 is NULL)
        where EXISTS (
          select  
              ref_1.student_id2 as c0, 
              ref_3.student_id4 as c1, 
              ref_2.ttt as c2, 
              ref_3.ttt as c3, 
              ref_1.student_id2 as c4, 
              ref_1.student_id as c5, 
              ref_1.student_id2 as c6, 
              ref_3.ttt as c7, 
              ref_2.student_id4 as c8, 
              ref_3.xxxxxxxx as c9, 
              ref_3.ttt as c10
            from 
              students3 as ref_3
            where ref_3.ttt >
-- 78804478
 ref_2.ttt)) as subq_1
    on (PERIOD_ADD
-- 588824910
(
          subq_1.c2,
          subq_1.c2) |
-- 266510489
 subq_1.c2)
where (coalesce(case when (EXISTS (
            select  
                subq_1.c0 as c0, 
                subq_0.c6 as c1, 
                subq_1.c0 as c2, 
                ref_4.xxxxxxxx as c3, 
                ref_4.ttt as c4, 
                subq_0.c1 as c5, 
                (select xxxxxxxx from students3)
                   as c6, 
                ref_4.xxxxxxxx as c7, 
                subq_1.c0 as c8, 
                ref_4.student_id4 as c9, 
                subq_1.c1 as c10, 
                subq_1.c2 as c11
              from 
                students3 as ref_4
              where (1=1))) 
          or (subq_1.c0 is NULL) then subq_0.c4 else subq_0.c4 end
        ,
      subq_0.c0) AND
-- 842217685
 subq_1.c2) 
  or ((VALUES
-- 1003852790
(
        subq_1.c1) >
-- 95737916
 subq_1.c0) 
    or (EXISTS (
      select  
          subq_0.c8 as c0, 
          subq_1.c1 as c1, 
          subq_1.c0 as c2, 
          subq_1.c0 as c3
        from 
          students3 as ref_5
        where (ref_5.ttt &
-- 201412843
 subq_0.c0) 
          and (EXISTS (
            select  
                ref_5.ttt as c0, 
                ref_5.xxxxxxxx as c1, 
                ref_5.student_id4 as c2, 
                ref_6.student_id2 as c3
              from 
                students as ref_6
              where ref_5.student_id4 is NULL)))))