select  
  nullif(subq_1.c5,
    subq_1.c1) as c0, 
  subq_1.c6 as c1, 
  IFNULL
-- 1364718335
(
    null,
    subq_0.c3) as c2, 
  subq_0.c1 as c3, 
  subq_0.c2 as c4, 
  subq_0.c0 as c5
from 
  (select  
          ref_0.student_id2 as c0, 
          ref_1.student_id4 as c1, 
          ref_1.ttt as c2, 
          ref_1.xxxxxxxx as c3
        from 
          students as ref_0
            inner join students3 as ref_1
            on (ref_1.ttt |
-- 1544378032
 ref_1.xxxxxxxx)
        where ref_0.student_id3 *
-- 1140551921
 ref_1.ttt) as subq_0
    right join (select  
          (select xxxxxxxx from students3)
             as c0, 
          ref_2.student_id2 as c1, 
          (select xxxxxxxx from students3)
             as c2, 
          (select xxxxxxxx from students3)
             as c3, 
          ref_2.student_id3 as c4, 
          ref_2.student_id2 as c5, 
          ref_2.student_id as c6
        from 
          students as ref_2
        where ref_2.student_id3 is NULL) as subq_1
    on ((select ttt from students3)
           XOR
-- 1148307840
 subq_1.c4)
where case when subq_0.c2 =
-- 1883563305
 MINUTE
-- 1316054947
(
        subq_1.c5) then VALUES
-- 2114598437
(
      subq_0.c2) else VALUES
-- 2114598437
(
      subq_0.c2) end
     <
-- 143772480
 null