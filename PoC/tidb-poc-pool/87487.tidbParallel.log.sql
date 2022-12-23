select  
  ref_7.student_id as c0, 
  case when subq_0.c5 LIKE
-- 192669635
 subq_1.c0 then ADDDATE
-- 1992960645
(
      subq_0.c1,
      subq_1.c0) else ADDDATE
-- 1992960645
(
      subq_0.c1,
      subq_1.c0) end
     as c1, 
  ref_7.student_id3 as c2, 
  subq_0.c3 as c3
from 
  (select  
          ref_0.student_id2 as c0, 
          (select ttt from students3)
             as c1, 
          ref_0.student_id as c2, 
          ref_0.student_id3 as c3, 
          32 as c4, 
          ref_0.student_id2 as c5
        from 
          students as ref_0
        where EXISTS (
          select  
              ref_0.student_id2 as c0, 
              ref_3.ttt as c1, 
              ref_2.student_id4 as c2, 
              ref_0.student_id as c3, 
              ref_0.student_id as c4, 
              ref_0.student_id2 as c5, 
              ref_2.xxxxxxxx as c6, 
              (select student_id2 from students)
                 as c7, 
              ref_1.student_id3 as c8, 
              ref_3.ttt as c9, 
              ref_3.xxxxxxxx as c10, 
              ref_2.ttt as c11
            from 
              students as ref_1
                  right join students3 as ref_2
                  on (ref_2.xxxxxxxx LIKE
-- 582599982
 ref_2.ttt)
                left join students3 as ref_3
                on (ref_0.student_id is NULL)
            where ref_0.student_id2 ||
-- 820923254
 ref_0.student_id2)) as subq_0
    left join (select  
            ref_6.xxxxxxxx as c0, 
            ref_6.student_id4 as c1
          from 
            students3 as ref_4
                inner join students3 as ref_5
                on (ref_4.xxxxxxxx = ref_5.xxxxxxxx )
              inner join students3 as ref_6
              on (ref_5.xxxxxxxx = ref_6.xxxxxxxx )
          where ref_5.student_id4 *
-- 1696009183
 ref_6.xxxxxxxx) as subq_1
      inner join students as ref_7
      on ((select xxxxxxxx from students3)
             >
-- 547462078
 subq_1.c0)
    on (subq_0.c4 = subq_1.c1 )
where (ref_7.student_id3 is NULL) 
  or (VALUES
-- 508006438
(
      ref_7.student_id2) /
-- 1973870590
 null)