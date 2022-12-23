select  
  subq_0.c4 as c0, 
  ref_1.ttt as c1, 
  case when ref_1.ttt XOR
-- 1482070158
 ref_1.ttt then ref_1.ttt else ref_1.ttt end
     as c2, 
  subq_0.c0 as c3, 
  ref_1.student_id4 as c4, 
  ref_1.ttt as c5, 
  ref_1.xxxxxxxx as c6, 
  ref_1.xxxxxxxx as c7, 
  subq_0.c0 as c8, 
  (select student_id4 from students3)
     as c9, 
  subq_0.c2 as c10, 
  ref_1.student_id4 as c11, 
  subq_0.c1 as c12, 
  ref_1.xxxxxxxx as c13, 
  subq_0.c5 as c14, 
  subq_0.c5 as c15, 
  nullif(ref_1.ttt,
    ref_1.ttt) as c16, 
  subq_0.c7 as c17, 
  subq_0.c3 as c18, 
  ref_1.ttt as c19, 
  nullif(case when ((select ttt from students3)
             *
-- 1973870590
 subq_0.c4) 
        and (ref_1.ttt OR
-- 693441153
 ref_1.ttt) then ref_1.student_id4 else ref_1.student_id4 end
      ,
    subq_0.c6) as c20
from 
  (select  
          ref_0.student_id as c0, 
          ref_0.student_id as c1, 
          ref_0.student_id as c2, 
          ref_0.student_id3 as c3, 
          ref_0.student_id2 as c4, 
          ref_0.student_id3 as c5, 
          ref_0.student_id as c6, 
          ref_0.student_id3 as c7
        from 
          students as ref_0
        where (1<>1)) as subq_0
    left join students3 as ref_1
    on (subq_0.c4 is NULL)
where ((ref_1.student_id4 OR
-- 985381474
 subq_0.c5) 
    or (ref_1.ttt !=
-- 540672475
 ref_1.ttt)) 
  and (((ref_1.ttt &
-- 41429801
 case when 6 is not NULL then VALUES
-- 1997806484
(
            ref_1.ttt) else VALUES
-- 1997806484
(
            ref_1.ttt) end
          ) 
      or (ref_1.xxxxxxxx <=
-- 76645762
 subq_0.c4)) 
    or (subq_0.c6 AND
-- 582599982
 subq_0.c6))