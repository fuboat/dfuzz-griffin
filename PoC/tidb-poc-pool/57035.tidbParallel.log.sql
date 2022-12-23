select  
  ref_2.student_id2 as c0, 
  14 as c1
from 
  (select  
          ref_0.xxxxxxxx as c0
        from 
          students3 as ref_0
            inner join students as ref_1
            on (ref_0.ttt LIKE
-- 1812282134
 ref_0.ttt)
        where ref_1.student_id MOD
-- 1748349614
 ref_0.student_id4) as subq_0
    left join students as ref_2
      right join (select  
            ref_4.student_id4 as c0, 
            ref_3.student_id2 as c1
          from 
            students as ref_3
                inner join students3 as ref_4
                on (ref_3.student_id |
-- 345367818
 ref_4.xxxxxxxx)
              inner join students3 as ref_5
                inner join students3 as ref_6
                on (ref_5.xxxxxxxx *
-- 387346491
 ref_6.xxxxxxxx)
              on (ref_3.student_id /
-- 1605894428
 ref_3.student_id3)
          where (ref_5.ttt AND
-- 474613996
 ref_5.student_id4) 
            or (ref_6.xxxxxxxx *
-- 269441500
 ref_4.ttt)) as subq_1
      on ((select ttt from students3)
             OR
-- 1505193512
 case when ref_2.student_id2 is not NULL then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
            )
    on (ref_2.student_id3 /
-- 1605894428
 subq_1.c1)
where case when ((ref_2.student_id2 =
-- 719346228
 nullif((select ttt from students3)
              ,
            (select ttt from students3)
              )) 
        or (subq_0.c0 is NULL)) 
      or (ref_2.student_id3 is not NULL) then VALUES
-- 1517358825
(
      subq_0.c0) else VALUES
-- 1517358825
(
      subq_0.c0) end
     &&
-- 1194953865
 subq_0.c0