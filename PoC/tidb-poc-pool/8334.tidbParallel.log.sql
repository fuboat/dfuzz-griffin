select  
  subq_0.c0 as c0
from 
  (select  
        nullif(ref_0.ttt,
          coalesce(ref_0.ttt,
            ref_0.ttt)) as c0, 
        ref_0.xxxxxxxx as c1, 
        9 as c2, 
        ref_1.student_id2 as c3
      from 
        students3 as ref_0
            left join students as ref_1
                inner join students as ref_2
                on ((select ttt from students3)
                       >=
-- 1137949908
 (select xxxxxxxx from students3)
                      )
              left join students3 as ref_3
              on ((((select ttt from students3)
                         is NULL) 
                    or (ref_3.ttt %
-- 1131176229
 ref_2.student_id2)) 
                  or (((((1=1)) 
                        and ((ref_3.xxxxxxxx LIKE
-- 733053144
 null) 
                          and ((1<>1)))) 
                      or ((ref_3.xxxxxxxx <
-- 889023311
 ref_3.xxxxxxxx) 
                        and ((select student_id4 from students3)
                             >
-- 630668850
 ref_2.student_id2))) 
                    and (ref_1.student_id2 *
-- 1231192379
 ref_2.student_id2)))
            on (ref_3.xxxxxxxx *
-- 350322227
 ref_3.xxxxxxxx)
          right join students as ref_4
            left join students as ref_5
              inner join students3 as ref_6
              on (ref_6.student_id4 LIKE
-- 1219407971
 ref_5.student_id2)
            on (ref_5.student_id3 is not NULL)
          on (ref_1.student_id3 %
-- 412776091
 ref_2.student_id3)
      where VALUES
-- 1001271361
(
          ref_6.ttt) OR
-- 126107205
 ref_0.xxxxxxxx) as subq_0
where subq_0.c0 is NULL