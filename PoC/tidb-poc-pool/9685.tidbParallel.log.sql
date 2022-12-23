select  
  subq_1.c1 as c0, 
  ref_3.student_id4 as c1, 
  subq_1.c0 as c2, 
  case when EXISTS (
      select  
          ref_3.student_id4 as c0, 
          subq_0.c1 as c1
        from 
          students as ref_4
        where ref_3.xxxxxxxx <>
-- 1834612208
 subq_0.c0) then ref_3.xxxxxxxx else ref_3.xxxxxxxx end
     as c3, 
  subq_1.c0 as c4, 
  case when subq_0.c1 !=
-- 1340521365
 ref_3.xxxxxxxx then subq_1.c0 else subq_1.c0 end
     as c5, 
  ref_3.student_id4 as c6
from 
  (select  
          ref_0.student_id4 as c0, 
          ref_0.ttt as c1
        from 
          students3 as ref_0
        where ref_0.student_id4 is NULL) as subq_0
    left join (select  
            ref_2.student_id as c0, 
            ref_2.student_id2 as c1
          from 
            students as ref_1
              left join students as ref_2
              on ((select ttt from students3)
                     /
-- 626385313
 null)
          where (select xxxxxxxx from students3)
               AND
-- 792063497
 (select ttt from students3)
              ) as subq_1
      inner join students3 as ref_3
      on ((select ttt from students3)
             <=
-- 696458320
 ref_3.student_id4)
    on (ref_3.xxxxxxxx AND
-- 718824763
 ref_3.xxxxxxxx)
where LOCATE
-- 379787889
(
    VALUES
-- 334533029
(
      ref_3.ttt),
    ref_3.xxxxxxxx) &&
-- 1400264201
 ref_3.ttt