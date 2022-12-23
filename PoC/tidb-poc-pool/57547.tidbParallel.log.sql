select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2, 
  subq_0.c0 as c3, 
  subq_0.c0 as c4, 
  case when (select student_id from students)
         &
-- 752392754
 (select student_id from students)
         then subq_0.c0 else subq_0.c0 end
     as c5, 
  (select student_id2 from students)
     as c6, 
  subq_0.c0 as c7, 
  subq_0.c0 as c8, 
  subq_0.c0 as c9, 
  case when subq_0.c0 is not NULL then case when EXISTS (
        select  
            subq_0.c0 as c0
          from 
            students3 as ref_3
              inner join students as ref_4
              on (((1<>1)) 
                  or (ref_3.ttt <
-- 706043324
 ref_3.ttt))
          where subq_0.c0 is NULL) then subq_0.c0 else subq_0.c0 end
       else case when EXISTS (
        select  
            subq_0.c0 as c0
          from 
            students3 as ref_3
              inner join students as ref_4
              on (((1<>1)) 
                  or (ref_3.ttt <
-- 706043324
 ref_3.ttt))
          where subq_0.c0 is NULL) then subq_0.c0 else subq_0.c0 end
       end
     as c10, 
  subq_0.c0 as c11, 
  87 as c12, 
  WEEKDAY
-- 2084583195
(
    coalesce((select ttt from students3)
        ,
      null)) as c13
from 
  (select  
        ref_0.xxxxxxxx as c0
      from 
        students3 as ref_0
          inner join students as ref_1
            left join students as ref_2
            on ((select xxxxxxxx from students3)
                   |
-- 1319041805
 (select ttt from students3)
                  )
          on ((1<>1))
      where ref_0.xxxxxxxx &&
-- 1255179497
 ref_0.ttt) as subq_0
where case when subq_0.c0 AND
-- 1974806403
 CHAR
-- 1024027583
(
        FORMAT
-- 192433878
(
          AES_DECRYPT
-- 207621703
(
            null,
            (select ttt from students3)
              ),
          VALUES
-- 30817357
(
            subq_0.c0)),
        subq_0.c0) then coalesce((select student_id from students)
        ,
      (select student_id from students)
        ) else coalesce((select student_id from students)
        ,
      (select student_id from students)
        ) end
     <
-- 722308542
 11