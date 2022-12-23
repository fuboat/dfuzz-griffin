select  
  subq_2.c1 as c0
from 
  (select  
          (select ttt from students3)
             as c0, 
          subq_0.c5 as c1, 
          (select xxxxxxxx from students3)
             as c2, 
          subq_0.c1 as c3, 
          subq_0.c2 as c4, 
          subq_0.c4 as c5
        from 
          (select  
                ref_0.student_id as c0, 
                ref_0.student_id3 as c1, 
                ref_0.student_id as c2, 
                ref_0.student_id3 as c3, 
                ref_0.student_id as c4, 
                ref_0.student_id3 as c5, 
                ref_0.student_id3 as c6, 
                ref_0.student_id as c7, 
                ref_0.student_id as c8, 
                ref_0.student_id3 as c9
              from 
                students as ref_0
              where ((select xxxxxxxx from students3)
                     >=
-- 1887097654
 ref_0.student_id2) 
                and (ref_0.student_id3 is not NULL)) as subq_0
        where (select xxxxxxxx from students3)
             <
-- 213576803
 null) as subq_1
    inner join (select  
          ref_2.ttt as c0, 
          (select student_id from students)
             as c1
        from 
          students as ref_1
            left join students3 as ref_2
            on ((ref_1.student_id3 >
-- 481326312
 ref_2.xxxxxxxx) 
                and (ref_2.ttt MOD
-- 461669460
 ref_1.student_id2))
        where (1=1)) as subq_2
    on (subq_2.c0 is NULL)
where (subq_2.c0 &
-- 2036359196
 VALUES
-- 1043599384
(
      subq_1.c5)) 
  or (((1=1)) 
    and ((subq_2.c0 ^
-- 1287087586
 subq_2.c0) 
      or (subq_1.c0 MOD
-- 169687919
 subq_1.c2)))