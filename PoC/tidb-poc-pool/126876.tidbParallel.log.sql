select  
  COALESCE
-- 2141306666
(
    (select xxxxxxxx from students3)
      ,
    subq_0.c1) as c0, 
  ceil
-- 1267295090
(
    subq_0.c1) as c1, 
  subq_0.c0 as c2, 
  subq_0.c0 as c3, 
  subq_0.c1 as c4, 
  case when EXISTS (
      select  
          ref_3.student_id as c0, 
          subq_0.c1 as c1, 
          (select ttt from students3)
             as c2, 
          subq_0.c1 as c3, 
          subq_0.c1 as c4, 
          ref_3.student_id as c5, 
          ref_3.student_id as c6, 
          subq_0.c0 as c7, 
          ref_3.student_id3 as c8
        from 
          students as ref_3
        where (select xxxxxxxx from students3)
             &
-- 1092186634
 null) then (select xxxxxxxx from students3)
       else (select xxxxxxxx from students3)
       end
     as c5
from 
  (select  
        ref_1.student_id2 as c0, 
        ref_1.student_id3 as c1
      from 
        students as ref_0
          left join students as ref_1
          on (EXISTS (
              select  
                  ref_2.xxxxxxxx as c0
                from 
                  students3 as ref_2
                where (ref_2.xxxxxxxx OR
-- 1676431362
 ref_2.ttt) 
                  or (ref_2.ttt LIKE
-- 1402779368
 ref_2.xxxxxxxx)))
      where ref_0.student_id2 is NULL) as subq_0
where (case when EXISTS (
        select  
            ref_4.student_id2 as c0, 
            subq_0.c0 as c1
          from 
            students as ref_4
          where (select xxxxxxxx from students3)
               &
-- 1092186634
 (select xxxxxxxx from students3)
              ) then coalesce(coalesce((select ttt from students3)
            ,
          FROM_DAYS
-- 1279022527
(
            null)),
        (select ttt from students3)
          ) else coalesce(coalesce((select ttt from students3)
            ,
          FROM_DAYS
-- 1279022527
(
            null)),
        (select ttt from students3)
          ) end
       ||
-- 1088709635
 null) 
  or (POWER
-- 530115317
(
      subq_0.c1,
      null) !=
-- 371371000
 VALUES
-- 917627997
(
      subq_0.c0))