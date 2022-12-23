select  
  ref_0.ttt as c0, 
  case when ref_0.xxxxxxxx is NULL then 15 else 15 end
     as c1, 
  ref_0.student_id4 as c2, 
  59 as c3, 
  57 as c4, 
  ref_0.ttt as c5, 
  ref_0.student_id4 as c6, 
  case when ref_0.ttt LIKE
-- 2144167240
 ref_0.xxxxxxxx then ref_0.ttt else ref_0.ttt end
     as c7, 
  nullif(ref_0.xxxxxxxx,
    ref_0.xxxxxxxx) as c8
from 
  students3 as ref_0
    right join (select  
          ref_1.student_id as c0, 
          (select student_id3 from students)
             as c1, 
          (select student_id4 from students3)
             as c2, 
          ref_1.student_id3 as c3, 
          ref_1.student_id3 as c4, 
          ref_1.student_id3 as c5, 
          ref_1.student_id3 as c6
        from 
          students as ref_1
        where (((1=1)) 
            and ((select xxxxxxxx from students3)
                 *
-- 1535406671
 (select xxxxxxxx from students3)
                )) 
          or (ref_1.student_id3 <=
-- 983866662
 (select xxxxxxxx from students3)
              )) as subq_0
    on (ref_0.ttt OR
-- 1787171368
 ref_0.ttt)
where ref_0.xxxxxxxx &
-- 1883490248
 VALUES
-- 738153978
(
    ref_0.xxxxxxxx)