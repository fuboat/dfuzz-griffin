select  
  subq_0.c6 as c0, 
  subq_1.c0 as c1
from 
  (select  
          (select student_id from students)
             as c0, 
          ref_0.student_id as c1, 
          ref_0.student_id as c2, 
          ref_0.student_id3 as c3, 
          ref_0.student_id3 as c4, 
          ref_0.student_id3 as c5, 
          ref_0.student_id3 as c6
        from 
          students as ref_0
        where nullif((select ttt from students3)
              ,
            (select ttt from students3)
              ) <
-- 356314592
 case when (ref_0.student_id &
-- 258493785
 ref_0.student_id3) 
              or ((select ttt from students3)
                   /
-- 2006254466
 (select xxxxxxxx from students3)
                  ) then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
            ) as subq_0
    right join (select  
          ref_1.ttt as c0, 
          ref_1.student_id4 as c1, 
          ref_1.student_id4 as c2
        from 
          students3 as ref_1
        where ref_1.ttt !=
-- 822500760
 (select xxxxxxxx from students3)
            ) as subq_1
    on (null *
-- 562824495
 case when (select xxxxxxxx from students3)
               /
-- 1846158627
 (select xxxxxxxx from students3)
               then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
          )
where ((subq_1.c0 |
-- 941883880
 subq_1.c0) 
    and (case when ((select xxxxxxxx from students3)
               is not NULL) 
          and ((null ^
-- 499684410
 null) 
            and ((((select xxxxxxxx from students3)
                     AND
-- 1256437032
 subq_1.c0) 
                or (subq_0.c2 MOD
-- 1617305843
 subq_1.c1)) 
              or (subq_0.c5 XOR
-- 697661741
 subq_1.c1))) then subq_0.c2 else subq_0.c2 end
         is NULL)) 
  and (subq_0.c2 <>
-- 1909757532
 VALUES
-- 426916269
(
      subq_0.c1))