select  
  subq_0.c8 as c0, 
  case when ((subq_0.c5 >
-- 605419535
 subq_1.c2) 
        and (subq_0.c0 *
-- 1952822940
 subq_0.c1)) 
      and (subq_0.c0 &&
-- 933773484
 subq_0.c8) then subq_0.c1 else subq_0.c1 end
     as c1, 
  (select student_id4 from students3)
     as c2, 
  subq_1.c2 as c3, 
  subq_1.c3 as c4, 
  case when subq_0.c1 ^
-- 1989753853
 subq_0.c6 then subq_1.c3 else subq_1.c3 end
     as c5, 
  subq_1.c1 as c6
from 
  (select  
          ref_1.xxxxxxxx as c0, 
          ref_0.ttt as c1, 
          ref_0.student_id4 as c2, 
          ref_1.ttt as c3, 
          ref_1.ttt as c4, 
          ref_1.student_id4 as c5, 
          83 as c6, 
          ref_0.ttt as c7, 
          ref_0.ttt as c8, 
          ref_1.ttt as c9
        from 
          students3 as ref_0
            inner join students3 as ref_1
            on ((1<>1))
        where ref_1.ttt !=
-- 388568830
 ref_0.ttt) as subq_0
    left join (select  
          ref_2.student_id4 as c0, 
          ref_2.ttt as c1, 
          ref_2.xxxxxxxx as c2, 
          ref_2.student_id4 as c3, 
          ref_2.ttt as c4
        from 
          students3 as ref_2
        where (ref_2.xxxxxxxx &
-- 1469669516
 ref_2.student_id4) 
          and ((select ttt from students3)
               AND
-- 204393169
 ref_2.xxxxxxxx)) as subq_1
    on (subq_0.c5 <=
-- 1651945308
 subq_0.c0)
where coalesce(VALUES
-- 1220637267
(
      subq_0.c0),
    subq_0.c9) =
-- 2110122439
 subq_1.c2