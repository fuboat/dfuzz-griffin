select  
  nullif(subq_1.c0,
    11) as c0, 
  case when EXISTS (
      select  
          subq_1.c1 as c0, 
          (select xxxxxxxx from students3)
             as c1, 
          ref_4.student_id4 as c2, 
          subq_1.c0 as c3, 
          ref_5.student_id as c4, 
          subq_0.c3 as c5
        from 
          students3 as ref_2
            inner join students as ref_3
              left join students3 as ref_4
                right join students as ref_5
                on (ref_4.ttt <>
-- 1159687061
 ref_4.xxxxxxxx)
              on (subq_0.c3 LIKE
-- 1411955571
 subq_0.c0)
            on (ref_4.student_id4 is NULL)
        where ((select ttt from students3)
               =
-- 850912812
 ref_2.student_id4) 
          and ((1=1))) then subq_1.c0 else subq_1.c0 end
     as c1
from 
  (select  
          ref_0.xxxxxxxx as c0, 
          ref_0.ttt as c1, 
          ref_0.ttt as c2, 
          ref_0.xxxxxxxx as c3, 
          (select student_id3 from students)
             as c4
        from 
          students3 as ref_0
        where ref_0.xxxxxxxx ||
-- 1662944351
 (select xxxxxxxx from students3)
            ) as subq_0
    right join (select  
          ref_1.student_id2 as c0, 
          ref_1.student_id as c1
        from 
          students as ref_1
        where (1<>1)) as subq_1
    on (subq_0.c4 = subq_1.c0 )
where subq_0.c0 <
-- 512506048
 VALUES
-- 306217788
(
    subq_0.c3)