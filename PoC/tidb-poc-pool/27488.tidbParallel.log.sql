select  
  subq_0.c1 as c0, 
  subq_0.c1 as c1
from 
  (select  
        ref_2.student_id as c0, 
        ref_2.student_id2 as c1, 
        ref_1.student_id2 as c2, 
        ref_4.student_id as c3
      from 
        students as ref_0
          right join students as ref_1
              inner join students as ref_2
              on ((select ttt from students3)
                     |
-- 480226227
 ref_2.student_id2)
            inner join students3 as ref_3
              left join students as ref_4
              on (ref_4.student_id2 is NULL)
            on (ref_1.student_id3 is not NULL)
          on (ref_3.ttt /
-- 32548430
 null)
      where ref_2.student_id2 /
-- 1066588368
 ref_1.student_id2) as subq_0
where ((subq_0.c3 XOR
-- 1832181950
 case when (select xxxxxxxx from students3)
             &&
-- 960264862
 null then case when (select xxxxxxxx from students3)
               &&
-- 1617368246
 (select ttt from students3)
               then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           else case when (select xxxxxxxx from students3)
               &&
-- 1617368246
 (select ttt from students3)
               then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           end
        ) 
    or (((subq_0.c1 >=
-- 1842843533
 null) 
        and (((1=1)) 
          or (19 is not NULL))) 
      and ((((select ttt from students3)
               &&
-- 1292870783
 subq_0.c3) 
          or ((select ttt from students3)
               OR
-- 20725917
 (select ttt from students3)
              )) 
        or ((1<>1))))) 
  or (VALUES
-- 2043038624
(
      subq_0.c2) >=
-- 454684616
 subq_0.c0)