select  
  case when subq_0.c5 XOR
-- 1541027284
 subq_0.c5 then ref_4.student_id2 else ref_4.student_id2 end
     as c0, 
  ref_4.student_id2 as c1, 
  LCASE
-- 568534702
(
    case when subq_0.c6 |
-- 1859031536
 subq_0.c0 then subq_0.c1 else subq_0.c1 end
      ) as c2, 
  ref_4.student_id as c3, 
  ref_4.student_id as c4, 
  ref_3.student_id2 as c5
from 
  (select  
          ref_0.xxxxxxxx as c0, 
          case when (ref_2.student_id2 =
-- 697517721
 ref_1.ttt) 
              and (ref_1.student_id4 %
-- 1973594324
 ref_0.ttt) then ref_1.ttt else ref_1.ttt end
             as c1, 
          ref_1.student_id4 as c2, 
          ref_1.ttt as c3, 
          ref_1.student_id4 as c4, 
          ref_0.ttt as c5, 
          ref_2.student_id3 as c6, 
          (select xxxxxxxx from students3)
             as c7, 
          ref_0.student_id4 as c8, 
          ref_2.student_id as c9, 
          ref_1.student_id4 as c10
        from 
          students3 as ref_0
              right join students3 as ref_1
              on (ref_0.ttt is NULL)
            inner join students as ref_2
            on (ref_0.xxxxxxxx <>
-- 1069755936
 ref_0.ttt)
        where ref_1.xxxxxxxx AND
-- 932026304
 ref_0.ttt) as subq_0
    inner join students as ref_3
      left join students as ref_4
      on ((select ttt from students3)
             ||
-- 991810563
 null)
    on ((VALUES
-- 336428585
(
            ref_3.student_id3) <=
-- 1238433452
 ref_3.student_id3) 
        or (subq_0.c8 <=
-- 1977648522
 subq_0.c10))
where ref_4.student_id is NULL