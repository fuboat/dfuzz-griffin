select  
  subq_0.c6 as c0, 
  ref_0.student_id as c1, 
  ref_0.student_id2 as c2, 
  subq_0.c6 as c3, 
  case when ((select xxxxxxxx from students3)
           AND
-- 669908538
 (select xxxxxxxx from students3)
          ) 
      or (nullif((select ttt from students3)
            ,
          (select ttt from students3)
            ) &&
-- 959997301
 (select student_id from students)
          ) then subq_0.c7 else subq_0.c7 end
     as c4, 
  subq_0.c3 as c5
from 
  students as ref_0
    right join (select  
          ref_1.student_id3 as c0, 
          ref_2.student_id as c1, 
          ref_2.student_id3 as c2, 
          ref_1.student_id2 as c3, 
          ref_1.student_id2 as c4, 
          ref_1.student_id as c5, 
          ref_1.student_id2 as c6, 
          ref_1.student_id as c7
        from 
          students as ref_1
            right join students as ref_2
            on (ref_2.student_id %
-- 149798315
 (select ttt from students3)
                  )
        where null <
-- 654887343
 ref_2.student_id) as subq_0
    on ((null *
-- 1120048829
 INSTR
-- 388450127
(
            (select xxxxxxxx from students3)
              ,
            (select ttt from students3)
              )) 
        or ((ref_0.student_id2 <=
-- 1884167637
 (select student_id4 from students3)
              ) 
          and (null >
-- 1371499336
 null)))
where atan2
-- 1402182467
(
    DAYOFMONTH
-- 234799752
(
      VALUES
-- 6555366
(
        subq_0.c2)),
    subq_0.c6) is NULL