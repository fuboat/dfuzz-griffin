select  
  subq_0.c2 as c0, 
  subq_0.c0 as c1, 
  subq_0.c2 as c2, 
  subq_0.c2 as c3
from 
  (select  
        ref_5.ttt as c0, 
        ref_3.xxxxxxxx as c1, 
        ref_3.xxxxxxxx as c2
      from 
        students3 as ref_0
              right join students as ref_1
              on ((((ref_0.student_id4 *
-- 89228512
 ref_0.student_id4) 
                      and ((1<>1))) 
                    or (ref_0.student_id4 MOD
-- 1629721921
 ref_0.xxxxxxxx)) 
                  or ((33 <>
-- 1602923303
 ref_1.student_id2) 
                    and (((1<>1)) 
                      and (ref_1.student_id3 <
-- 818149925
 ref_0.xxxxxxxx))))
            right join students as ref_2
                left join students3 as ref_3
                  inner join students3 as ref_4
                  on (ref_3.student_id4 >=
-- 1930028522
 ref_4.student_id4)
                on ((null <=
-- 1492181390
 ref_4.ttt) 
                    and (((1=1)) 
                      or (ref_4.ttt <>
-- 535757813
 ref_4.ttt)))
              inner join students3 as ref_5
              on ((select ttt from students3)
                     XOR
-- 2019597553
 ref_4.xxxxxxxx)
            on (ref_2.student_id <>
-- 629827407
 ref_5.xxxxxxxx)
          inner join students3 as ref_6
          on (ref_3.xxxxxxxx is NULL)
      where (((select xxxxxxxx from students3)
               *
-- 1086082669
 ref_6.xxxxxxxx) 
          and (ref_4.student_id4 &&
-- 2033062548
 (select xxxxxxxx from students3)
              )) 
        or ((1=1))) as subq_0
where (VALUES
-- 179870931
(
      subq_0.c2) /
-- 1200100805
 case when ((28 /
-- 1200100805
 subq_0.c2) 
          or (subq_0.c0 is NULL)) 
        or (null *
-- 1954319094
 subq_0.c0) then subq_0.c2 else subq_0.c2 end
      ) 
  and (subq_0.c0 is not NULL)