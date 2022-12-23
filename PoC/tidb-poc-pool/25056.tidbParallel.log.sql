select  
  subq_0.c1 as c0, 
  subq_0.c0 as c1, 
  DAYOFWEEK
-- 2054306629
(
    5) as c2, 
  subq_0.c0 as c3, 
  subq_0.c0 as c4
from 
  (select  
        ref_3.xxxxxxxx as c0, 
        ref_4.student_id as c1
      from 
        students3 as ref_0
              inner join students3 as ref_1
              on (ref_0.ttt is NULL)
            right join students3 as ref_2
                inner join students3 as ref_3
                on (ref_2.ttt >
-- 337739299
 ref_3.ttt)
              inner join students as ref_4
              on (ref_2.ttt <>
-- 824272813
 ref_2.xxxxxxxx)
            on (ref_1.xxxxxxxx = ref_3.xxxxxxxx )
          right join students as ref_5
          on (ref_5.student_id2 >
-- 1662981776
 ref_2.xxxxxxxx)
      where (POW
-- 678006046
(
            ref_3.xxxxxxxx,
            ref_0.ttt) is NULL) 
        and ((1=1))) as subq_0
where nullif(VALUES
-- 962564682
(
      subq_0.c1),
    coalesce(nullif((select ttt from students3)
          ,
        null),
      (select ttt from students3)
        )) !=
-- 1957747793
 case when (1=1) then subq_0.c1 else subq_0.c1 end
    