select  
  subq_0.c1 as c0, 
  subq_0.c1 as c1, 
  subq_0.c0 as c2, 
  subq_0.c0 as c3, 
  subq_0.c0 as c4, 
  subq_0.c1 as c5, 
  subq_0.c1 as c6
from 
  (select  
        ref_5.ttt as c0, 
        ref_3.ttt as c1
      from 
        students as ref_0
            right join students3 as ref_1
            on (ref_1.xxxxxxxx XOR
-- 433142383
 ref_1.ttt)
          left join students as ref_2
            right join students3 as ref_3
              left join students as ref_4
                inner join students3 as ref_5
                on (((ref_4.student_id /
-- 296638053
 ref_4.student_id2) 
                      and (ref_5.student_id4 /
-- 1307347180
 ref_5.xxxxxxxx)) 
                    or (ref_4.student_id3 MOD
-- 484036461
 ref_5.xxxxxxxx))
              on (ref_3.ttt is NULL)
            on (ref_3.ttt %
-- 2093428923
 ref_5.xxxxxxxx)
          on (ref_3.xxxxxxxx is not NULL)
      where nullif(ref_2.student_id3,
          ref_5.student_id4) !=
-- 388568830
 ref_1.xxxxxxxx) as subq_0
where case when subq_0.c1 ||
-- 1174425672
 (select xxxxxxxx from students3)
         then case when subq_0.c0 |
-- 434614255
 subq_0.c0 then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
       else case when subq_0.c0 |
-- 434614255
 subq_0.c0 then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
       end
     <=
-- 899412819
 coalesce((select xxxxxxxx from students3)
      ,
    nullif(VALUES
-- 1960985290
(
        subq_0.c1),
      (select xxxxxxxx from students3)
        ))