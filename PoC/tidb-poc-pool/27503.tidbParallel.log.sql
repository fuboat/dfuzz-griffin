select  
  subq_0.c2 as c0, 
  subq_0.c2 as c1, 
  subq_0.c1 as c2
from 
  (select  
        ref_6.student_id as c0, 
        ref_6.student_id2 as c1, 
        ref_0.student_id2 as c2
      from 
        students as ref_0
                inner join students as ref_1
                on (ref_0.student_id <>
-- 1245041636
 (select ttt from students3)
                      )
              left join students as ref_2
              on (((select ttt from students3)
                       XOR
-- 75993010
 (select ttt from students3)
                      ) 
                  or (ref_0.student_id |
-- 1222118486
 ref_2.student_id3))
            right join students3 as ref_3
              right join students3 as ref_4
              on (ref_4.xxxxxxxx &
-- 511066057
 ref_3.ttt)
            on (ref_3.xxxxxxxx OR
-- 1913338638
 ref_3.xxxxxxxx)
          inner join students3 as ref_5
            right join students as ref_6
              right join students as ref_7
              on ((1<>1))
            on (ref_5.xxxxxxxx OR
-- 1720065891
 ref_5.ttt)
          on (((1=1)) 
              or ((1=1)))
      where (select ttt from students3)
           ^
-- 1536932342
 ref_3.xxxxxxxx) as subq_0
where TRUNCATE
-- 1205941834
(
    null,
    VALUES
-- 1543216584
(
      subq_0.c1)) %
-- 1831172301
 case when subq_0.c0 ^
-- 2025270015
 subq_0.c2 then nullif(case when (select xxxxxxxx from students3)
             ^
-- 48701790
 (select ttt from students3)
             then (select ttt from students3)
           else (select ttt from students3)
           end
        ,
      (select ttt from students3)
        ) else nullif(case when (select xxxxxxxx from students3)
             ^
-- 48701790
 (select ttt from students3)
             then (select ttt from students3)
           else (select ttt from students3)
           end
        ,
      (select ttt from students3)
        ) end
    