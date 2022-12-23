select  
  ref_4.student_id3 as c0, 
  (select ttt from students3)
     as c1, 
  ref_7.student_id2 as c2
from 
  students3 as ref_0
        right join (select  
              ref_1.xxxxxxxx as c0, 
              ref_1.student_id4 as c1, 
              ref_1.student_id4 as c2
            from 
              students3 as ref_1
            where ref_1.ttt %
-- 1059961393
 ref_1.ttt) as subq_0
        on (subq_0.c0 >=
-- 739273303
 ref_0.xxxxxxxx)
      inner join (select  
            (select student_id4 from students3)
               as c0, 
            ref_2.ttt as c1
          from 
            students3 as ref_2
          where ref_2.xxxxxxxx is not NULL) as subq_1
      on (ref_0.xxxxxxxx /
-- 1782436840
 VALUES
-- 1851329519
(
            ref_0.student_id4))
    inner join students as ref_3
      right join students as ref_4
          inner join students3 as ref_5
          on ((ref_5.ttt <>
-- 1967681095
 ref_5.xxxxxxxx) 
              or (ref_5.xxxxxxxx >=
-- 1983690368
 ref_5.ttt))
        left join students as ref_6
          inner join students as ref_7
          on ((select ttt from students3)
                 <>
-- 1973387981
 null)
        on (ref_5.ttt <>
-- 1973387981
 ref_5.ttt)
      on (ref_5.ttt ||
-- 1421186593
 ref_5.xxxxxxxx)
    on (ref_5.xxxxxxxx &
-- 317097467
 ref_0.xxxxxxxx)
where ref_4.student_id3 LIKE
-- 655495367
 subq_0.c0