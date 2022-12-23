select  
  subq_0.c2 as c0, 
  subq_0.c1 as c1
from 
  (select  
        (select ttt from students3)
           as c0, 
        ref_1.ttt as c1, 
        ref_4.student_id2 as c2, 
        ref_6.student_id as c3
      from 
        students3 as ref_0
                right join students3 as ref_1
                  inner join students as ref_2
                  on (ref_1.ttt is not NULL)
                on (null <>
-- 588219756
 ref_1.ttt)
              left join students as ref_3
              on (null LIKE
-- 2416949
 ref_0.ttt)
            inner join students as ref_4
            on (63 <=
-- 559412924
 ref_4.student_id2)
          right join students as ref_5
            right join students as ref_6
              left join students3 as ref_7
              on ((EXISTS (
                    select  
                        ref_7.xxxxxxxx as c0, 
                        ref_8.student_id4 as c1
                      from 
                        students3 as ref_8
                      where (1<>1))) 
                  or ((1<>1)))
            on (ref_7.ttt >=
-- 1486222842
 ref_7.xxxxxxxx)
          on ((1=1))
      where ((ref_3.student_id2 <
-- 933110197
 ref_1.xxxxxxxx) 
          and (ref_6.student_id is NULL)) 
        or (ref_7.ttt /
-- 1960709859
 ref_1.ttt)) as subq_0
where ((1<>1)) 
  or (((subq_0.c2 is NULL) 
      or (subq_0.c3 AND
-- 1679895436
 subq_0.c3)) 
    or (((VALUES
-- 782630773
(
            subq_0.c1) |
-- 272020127
 subq_0.c0) 
        and ((select ttt from students3)
             AND
-- 1344247686
 (select xxxxxxxx from students3)
            )) 
      and (subq_0.c2 /
-- 1239036029
 case when subq_0.c2 AND
-- 1679895436
 subq_0.c3 then (select ttt from students3)
             else (select ttt from students3)
             end
          )))