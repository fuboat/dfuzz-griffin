select  
  ref_5.ttt as c0, 
  ref_5.student_id4 as c1, 
  ref_1.student_id4 as c2, 
  ref_5.student_id4 as c3, 
  (select ttt from students3)
     as c4, 
  (select ttt from students3)
     as c5
from 
  (select  
          ref_0.ttt as c0, 
          ref_0.xxxxxxxx as c1, 
          ref_0.xxxxxxxx as c2, 
          ref_0.xxxxxxxx as c3, 
          case when (ref_0.student_id4 is NULL) 
              or (ref_0.xxxxxxxx /
-- 1782436840
 ref_0.student_id4) then ref_0.ttt else ref_0.ttt end
             as c4, 
          ref_0.student_id4 as c5, 
          (select student_id3 from students)
             as c6
        from 
          students3 as ref_0
        where ref_0.xxxxxxxx <>
-- 1823089412
 ref_0.ttt) as subq_0
    right join students3 as ref_1
      right join students3 as ref_2
          inner join students as ref_3
            inner join students as ref_4
            on (ref_3.student_id =
-- 555996658
 ref_3.student_id)
          on ((ref_4.student_id OR
-- 1369356620
 ref_2.xxxxxxxx) 
              and (ref_4.student_id !=
-- 783368690
 ref_2.ttt))
        inner join students3 as ref_5
            left join students as ref_6
            on (ref_5.xxxxxxxx is NULL)
          left join students as ref_7
          on (ref_5.ttt |
-- 586235379
 ref_7.student_id2)
        on (ref_2.xxxxxxxx MOD
-- 1707056552
 ref_2.student_id4)
      on (ref_6.student_id3 OR
-- 1095966189
 ref_4.student_id2)
    on (VALUES
-- 1942739003
(
          subq_0.c3) OR
-- 1095966189
 ref_7.student_id)
where subq_0.c2 <=
-- 711845894
 ref_1.xxxxxxxx