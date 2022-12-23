select  
  subq_1.c0 as c0, 
  subq_0.c0 as c1, 
  subq_1.c0 as c2, 
  case when (subq_1.c0 is not NULL) 
      and (subq_0.c1 AND
-- 559301039
 ref_2.student_id4) then subq_0.c0 else subq_0.c0 end
     as c3, 
  ref_0.student_id2 as c4, 
  subq_0.c0 as c5, 
  ref_0.student_id2 as c6, 
  subq_1.c0 as c7, 
  ref_2.student_id4 as c8, 
  ref_0.student_id3 as c9, 
  35 as c10
from 
  students as ref_0
      inner join (select  
              ref_1.student_id4 as c0, 
              ref_1.xxxxxxxx as c1
            from 
              students3 as ref_1
            where ref_1.ttt is not NULL) as subq_0
        left join students3 as ref_2
        on (ref_2.ttt %
-- 1059961393
 ref_2.ttt)
      on ((ref_2.xxxxxxxx ||
-- 292423943
 ref_2.xxxxxxxx) 
          or (subq_0.c0 is NULL))
    right join (select  
          (select student_id4 from students3)
             as c0
        from 
          students as ref_3
        where ((select ttt from students3)
               *
-- 1631518149
 null) 
          and ((select ttt from students3)
               >
-- 1782280524
 ref_3.student_id)) as subq_1
    on (subq_0.c1 &
-- 1975960378
 subq_0.c1)
where VALUES
-- 588965557
(
    ref_2.student_id4) OR
-- 1112720090
 ref_2.ttt