select  
  subq_1.c0 as c0, 
  subq_1.c0 as c1, 
  subq_1.c0 as c2, 
  subq_1.c0 as c3, 
  subq_1.c0 as c4, 
  subq_1.c0 as c5, 
  subq_1.c0 as c6
from 
  (select  
        ref_2.student_id as c0
      from 
        (select  
                ref_0.xxxxxxxx as c0, 
                ref_1.student_id2 as c1, 
                ref_1.student_id as c2, 
                ref_0.xxxxxxxx as c3, 
                ref_1.student_id3 as c4, 
                ref_0.student_id4 as c5, 
                ref_1.student_id2 as c6, 
                ref_1.student_id3 as c7, 
                (select student_id4 from students3)
                   as c8, 
                ref_0.xxxxxxxx as c9, 
                ref_1.student_id as c10
              from 
                students3 as ref_0
                  inner join students as ref_1
                  on ((ref_0.xxxxxxxx AND
-- 1786055776
 ref_0.xxxxxxxx) 
                      or (ref_0.student_id4 is not NULL))
              where (1=1)) as subq_0
          right join students as ref_2
            right join students3 as ref_3
            on (ref_3.student_id4 <=
-- 2067598095
 ref_3.ttt)
          on (((1=1)) 
              or (ref_3.xxxxxxxx >=
-- 1010173939
 subq_0.c3))
      where (select student_id4 from students3)
           !=
-- 831755997
 ref_3.ttt) as subq_1
where ((select xxxxxxxx from students3)
       LIKE
-- 1682613748
 case when subq_1.c0 &
-- 720770326
 DEGREES
-- 1363840163
(
          subq_1.c0) then case when ((select xxxxxxxx from students3)
               &&
-- 601396580
 subq_1.c0) 
          or (null >
-- 717637040
 subq_1.c0) then (select ttt from students3)
           else (select ttt from students3)
           end
         else case when ((select xxxxxxxx from students3)
               &&
-- 601396580
 subq_1.c0) 
          or (null >
-- 717637040
 subq_1.c0) then (select ttt from students3)
           else (select ttt from students3)
           end
         end
      ) 
  or (coalesce(VALUES
-- 545898702
(
        subq_1.c0),
      (select xxxxxxxx from students3)
        ) LIKE
-- 1125670350
 case when subq_1.c0 MOD
-- 1772054180
 case when (98 <
-- 1017309884
 subq_1.c0) 
            and ((subq_1.c0 MOD
-- 676184447
 (select xxxxxxxx from students3)
                  ) 
              and (subq_1.c0 MOD
-- 1772054180
 null)) then (select ttt from students3)
             else (select ttt from students3)
             end
           then null else null end
      )