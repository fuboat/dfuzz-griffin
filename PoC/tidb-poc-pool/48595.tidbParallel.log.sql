select  
  21 as c0, 
  coalesce(ref_0.student_id4,
    subq_1.c4) as c1, 
  (select student_id3 from students)
     as c2, 
  case when ((subq_0.c0 is not NULL) 
        or ((subq_1.c1 &
-- 1469669516
 subq_1.c3) 
          and ((select xxxxxxxx from students3)
               ^
-- 1098809452
 (select xxxxxxxx from students3)
              ))) 
      or (ref_0.ttt is NULL) then subq_1.c1 else subq_1.c1 end
     as c3, 
  subq_1.c3 as c4, 
  case when (1=1) then ref_0.student_id4 else ref_0.student_id4 end
     as c5, 
  POW
-- 684395173
(
    subq_0.c1,
    subq_1.c5) as c6, 
  (select xxxxxxxx from students3)
     as c7, 
  (select ttt from students3)
     as c8, 
  subq_1.c3 as c9, 
  subq_1.c1 as c10, 
  subq_1.c4 as c11
from 
  students3 as ref_0
    inner join (select  
            ref_2.ttt as c0, 
            (select student_id4 from students3)
               as c1
          from 
            students3 as ref_1
              inner join students3 as ref_2
              on ((((ref_2.ttt ||
-- 708956831
 ref_1.ttt) 
                      or ((ref_2.ttt ^
-- 413511965
 ref_2.ttt) 
                        or ((1=1)))) 
                    and (ref_1.student_id4 %
-- 258493785
 ref_2.ttt)) 
                  or (ref_2.student_id4 LIKE
-- 719824015
 ref_1.ttt))
          where ref_1.student_id4 /
-- 229713172
 ref_1.xxxxxxxx) as subq_0
      right join (select  
            ref_3.ttt as c0, 
            ref_3.xxxxxxxx as c1, 
            ref_3.xxxxxxxx as c2, 
            ref_3.ttt as c3, 
            ref_3.student_id4 as c4, 
            ref_3.ttt as c5
          from 
            students3 as ref_3
          where ref_3.ttt &
-- 260391565
 ref_3.ttt) as subq_1
      on (subq_1.c0 ||
-- 488059543
 subq_1.c1)
    on (subq_1.c2 MOD
-- 1287483036
 ref_0.xxxxxxxx)
where ref_0.xxxxxxxx |
-- 760207767
 case when VALUES
-- 466728141
(
        subq_1.c2) >
-- 1083651148
 subq_0.c0 then ref_0.xxxxxxxx else ref_0.xxxxxxxx end
    