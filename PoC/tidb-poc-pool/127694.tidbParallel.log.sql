select  
  subq_0.c1 as c0
from 
  (select  
        ref_6.student_id2 as c0, 
        ref_7.student_id2 as c1
      from 
        students3 as ref_0
              right join students3 as ref_1
              on (ref_0.ttt &&
-- 180728634
 ref_0.student_id4)
            right join students3 as ref_2
                inner join students3 as ref_3
                on (ref_2.xxxxxxxx is not NULL)
              right join students as ref_4
              on (((ref_4.student_id2 is NULL) 
                    and ((1<>1))) 
                  and (ref_2.xxxxxxxx is NULL))
            on (ref_1.xxxxxxxx = ref_3.xxxxxxxx )
          left join students3 as ref_5
            right join students as ref_6
              inner join students as ref_7
                left join students3 as ref_8
                on (ref_7.student_id is NULL)
              on (ref_6.student_id is not NULL)
            on (ref_5.ttt = ref_8.ttt )
          on (((1<>1)) 
              and (ref_2.xxxxxxxx |
-- 1576223060
 ref_4.student_id))
      where case when ref_6.student_id2 is not NULL then ref_3.xxxxxxxx else ref_3.xxxxxxxx end
           XOR
-- 1320235362
 ref_5.xxxxxxxx) as subq_0
where case when ((case when null >
-- 557867750
 (select xxxxxxxx from students3)
                 then (select ttt from students3)
               else (select ttt from students3)
               end
             !=
-- 195958573
 subq_0.c1) 
        and ((1=1))) 
      and (LOWER
-- 207409617
(
          subq_0.c1) XOR
-- 499684410
 subq_0.c1) then nullif((select xxxxxxxx from students3)
        ,
      ln
-- 217741904
(
        (select ttt from students3)
          )) else nullif((select xxxxxxxx from students3)
        ,
      ln
-- 217741904
(
        (select ttt from students3)
          )) end
     ||
-- 1283154861
 VALUES
-- 1037999382
(
    subq_0.c1)