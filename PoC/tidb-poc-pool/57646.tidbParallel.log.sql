select  
  case when (1=1) then subq_0.c9 else subq_0.c9 end
     as c0, 
  (select student_id3 from students)
     as c1, 
  subq_0.c9 as c2, 
  88 as c3, 
  subq_0.c1 as c4, 
  case when (((select xxxxxxxx from students3)
             ||
-- 828182238
 null) 
        and (subq_0.c10 &
-- 2091037287
 (select student_id4 from students3)
            )) 
      or (ref_1.ttt is not NULL) then ref_2.student_id3 else ref_2.student_id3 end
     as c5, 
  case when subq_0.c10 <=
-- 663114934
 subq_0.c3 then ref_1.xxxxxxxx else ref_1.xxxxxxxx end
     as c6, 
  subq_0.c3 as c7, 
  subq_0.c0 as c8, 
  ref_1.student_id4 as c9, 
  ref_1.xxxxxxxx as c10, 
  subq_0.c1 as c11, 
  case when subq_0.c1 AND
-- 1695511928
 ref_2.student_id2 then ref_2.student_id else ref_2.student_id end
     as c12, 
  subq_0.c13 as c13, 
  case when case when (subq_0.c13 is NULL) 
          and (subq_0.c5 is NULL) then (select ttt from students3)
           else (select ttt from students3)
           end
         XOR
-- 1913338638
 ref_1.ttt then ref_1.student_id4 else ref_1.student_id4 end
     as c14, 
  subq_0.c3 as c15, 
  ref_1.xxxxxxxx as c16, 
  subq_0.c11 as c17, 
  ref_1.student_id4 as c18, 
  case when ref_2.student_id3 XOR
-- 751713665
 case when (subq_0.c6 <=
-- 1439646991
 subq_0.c6) 
          or ((select xxxxxxxx from students3)
               LIKE
-- 1784155733
 ref_2.student_id) then subq_0.c0 else subq_0.c0 end
         then ref_2.student_id2 else ref_2.student_id2 end
     as c19, 
  ref_1.student_id4 as c20, 
  subq_0.c7 as c21, 
  subq_0.c0 as c22
from 
  (select  
          ref_0.xxxxxxxx as c0, 
          ref_0.xxxxxxxx as c1, 
          ref_0.student_id4 as c2, 
          ref_0.ttt as c3, 
          ref_0.xxxxxxxx as c4, 
          WEEK
-- 1520764736
(
            ref_0.xxxxxxxx,
            ref_0.student_id4) as c5, 
          ref_0.xxxxxxxx as c6, 
          ref_0.student_id4 as c7, 
          ref_0.xxxxxxxx as c8, 
          ref_0.student_id4 as c9, 
          ref_0.ttt as c10, 
          ref_0.xxxxxxxx as c11, 
          (select xxxxxxxx from students3)
             as c12, 
          ref_0.ttt as c13
        from 
          students3 as ref_0
        where ref_0.ttt ||
-- 1279899975
 ref_0.student_id4) as subq_0
    inner join students3 as ref_1
      right join students as ref_2
      on ((1=1))
    on (subq_0.c7 !=
-- 1887372903
 subq_0.c4)
where (subq_0.c2 AND
-- 662177809
 subq_0.c2) 
  or (VALUES
-- 419795180
(
      subq_0.c1) <
-- 702320482
 subq_0.c6)