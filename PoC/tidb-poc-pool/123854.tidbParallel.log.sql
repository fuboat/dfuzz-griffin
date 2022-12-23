select  
  subq_0.c3 as c0
from 
  (select  
            ref_0.student_id4 as c0, 
            ref_0.ttt as c1, 
            ref_0.xxxxxxxx as c2, 
            ref_0.xxxxxxxx as c3, 
            ref_0.student_id4 as c4
          from 
            students3 as ref_0
          where ref_0.xxxxxxxx !=
-- 336465782
 ref_0.ttt) as subq_0
      left join students as ref_1
            right join students3 as ref_2
            on (ref_2.xxxxxxxx >=
-- 1750003033
 ref_2.xxxxxxxx)
          left join (select  
                ref_3.student_id as c0, 
                ref_3.student_id2 as c1, 
                ref_3.student_id as c2, 
                ref_3.student_id as c3, 
                10 as c4
              from 
                students as ref_3
              where (select ttt from students3)
                   AND
-- 1448703729
 (select xxxxxxxx from students3)
                  ) as subq_1
          on (ref_1.student_id = subq_1.c0 )
        inner join students3 as ref_4
        on (ref_4.ttt %
-- 1059961393
 (select ttt from students3)
              )
      on (subq_0.c3 <
-- 502278611
 ref_4.ttt)
    inner join students as ref_5
      right join (select  
            ref_6.xxxxxxxx as c0, 
            ref_6.student_id4 as c1, 
            ref_6.xxxxxxxx as c2, 
            ref_6.xxxxxxxx as c3, 
            ref_6.student_id4 as c4, 
            ref_6.ttt as c5, 
            ref_6.ttt as c6, 
            ref_6.ttt as c7, 
            ref_6.student_id4 as c8, 
            ref_6.student_id4 as c9, 
            (select student_id3 from students)
               as c10, 
            ref_6.xxxxxxxx as c11, 
            ref_6.ttt as c12, 
            ref_6.student_id4 as c13, 
            ref_6.ttt as c14, 
            ref_6.xxxxxxxx as c15, 
            ref_6.student_id4 as c16, 
            ref_6.ttt as c17, 
            77 as c18, 
            (select xxxxxxxx from students3)
               as c19, 
            ref_6.student_id4 as c20, 
            ref_6.ttt as c21, 
            ref_6.ttt as c22, 
            ref_6.xxxxxxxx as c23
          from 
            students3 as ref_6
          where ref_6.ttt &
-- 84353895
 null) as subq_2
      on (ref_5.student_id2 = subq_2.c1 )
    on (subq_2.c19 MOD
-- 1708302647
 subq_2.c2)
where case when ref_2.xxxxxxxx is NULL then subq_2.c9 else subq_2.c9 end
     >
-- 1662981776
 coalesce(ref_1.student_id3,
    VALUES
-- 146266066
(
      subq_2.c12))