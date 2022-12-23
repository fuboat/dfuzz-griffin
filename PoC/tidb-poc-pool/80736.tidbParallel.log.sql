select  
  subq_0.c4 as c0, 
  subq_0.c0 as c1
from 
  (select  
          (select student_id4 from students3)
             as c0, 
          ref_0.student_id4 as c1, 
          ref_0.xxxxxxxx as c2, 
          ref_0.xxxxxxxx as c3, 
          ref_0.ttt as c4
        from 
          students3 as ref_0
        where ref_0.student_id4 !=
-- 1600141235
 ref_0.ttt) as subq_0
    left join (select  
            ref_1.student_id4 as c0, 
            ref_1.ttt as c1, 
            ref_1.ttt as c2, 
            ref_1.student_id4 as c3, 
            ref_1.xxxxxxxx as c4
          from 
            students3 as ref_1
          where ref_1.xxxxxxxx LIKE
-- 1989865605
 ref_1.ttt) as subq_1
      left join (select  
            (select ttt from students3)
               as c0
          from 
            students as ref_2
              inner join students as ref_3
                inner join students as ref_4
                on ((1=1))
              on ((1<>1))
          where (select xxxxxxxx from students3)
               LIKE
-- 1977573374
 ref_3.student_id) as subq_2
      on (subq_1.c1 is not NULL)
    on (subq_0.c3 = subq_1.c4 )
where subq_1.c0 XOR
-- 2078982033
 case when VALUES
-- 946899008
(
        subq_1.c3) OR
-- 1620289506
 subq_1.c1 then subq_1.c1 else subq_1.c1 end
    