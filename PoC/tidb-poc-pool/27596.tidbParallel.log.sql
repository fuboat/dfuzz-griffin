select  
  subq_1.c1 as c0, 
  subq_2.c5 as c1
from 
  (select  
          subq_0.c3 as c0, 
          subq_0.c0 as c1, 
          subq_0.c0 as c2
        from 
          (select  
                ref_0.student_id3 as c0, 
                ref_0.student_id2 as c1, 
                ref_0.student_id2 as c2, 
                ref_0.student_id as c3, 
                ref_0.student_id2 as c4, 
                ref_0.student_id2 as c5, 
                ref_0.student_id as c6
              from 
                students as ref_0
              where (select xxxxxxxx from students3)
                   AND
-- 559301039
 null) as subq_0
        where (select ttt from students3)
             ||
-- 703550253
 (select xxxxxxxx from students3)
            ) as subq_1
    right join (select  
          ref_2.student_id3 as c0, 
          case when ref_1.ttt <=
-- 1569229320
 ref_2.student_id2 then ref_2.student_id else ref_2.student_id end
             as c1, 
          ref_1.ttt as c2, 
          ref_2.student_id2 as c3, 
          ref_1.student_id4 as c4, 
          ref_2.student_id3 as c5
        from 
          students3 as ref_1
            left join students as ref_2
            on (ref_1.ttt is NULL)
        where ((ref_2.student_id2 &&
-- 221558440
 ref_1.ttt) 
            and (ref_1.xxxxxxxx >=
-- 1034514500
 (select ttt from students3)
                )) 
          and (ref_2.student_id2 /
-- 1605908235
 ref_1.ttt)) as subq_2
    on (subq_1.c1 = subq_2.c0 )
where case when ((coalesce(subq_2.c0,
            subq_2.c5) MOD
-- 2016764524
 null) 
        or ((select xxxxxxxx from students3)
             ^
-- 1047372231
 subq_2.c2)) 
      or (subq_2.c2 AND
-- 1679895436
 VALUES
-- 30817357
(
          subq_2.c2)) then subq_1.c0 else subq_1.c0 end
     /
-- 1789366143
 subq_2.c1