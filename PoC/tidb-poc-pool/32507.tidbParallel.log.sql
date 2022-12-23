select  
  subq_0.c8 as c0, 
  subq_0.c3 as c1, 
  JSON_LENGTH
-- 1237053542
(
    ref_1.student_id2,
    atan
-- 1032113190
(
      subq_0.c0,
      case when subq_0.c1 /
-- 2130794395
 ref_1.student_id2 then subq_0.c11 else subq_0.c11 end
        )) as c2, 
  (select student_id2 from students)
     as c3, 
  ref_1.student_id3 as c4, 
  subq_0.c2 as c5
from 
  (select  
          ref_0.ttt as c0, 
          (select student_id3 from students)
             as c1, 
          ref_0.ttt as c2, 
          (select student_id3 from students)
             as c3, 
          ref_0.student_id4 as c4, 
          ref_0.ttt as c5, 
          ref_0.ttt as c6, 
          ref_0.xxxxxxxx as c7, 
          case when (1<>1) then ref_0.ttt else ref_0.ttt end
             as c8, 
          ref_0.ttt as c9, 
          ref_0.ttt as c10, 
          ref_0.xxxxxxxx as c11, 
          ref_0.ttt as c12, 
          ref_0.xxxxxxxx as c13, 
          ref_0.xxxxxxxx as c14
        from 
          students3 as ref_0
        where ref_0.xxxxxxxx %
-- 982906996
 ref_0.ttt) as subq_0
    left join students as ref_1
    on ((subq_0.c4 <=
-- 434248626
 case when EXISTS (
              select  
                  ref_1.student_id3 as c0, 
                  ref_2.student_id4 as c1, 
                  ref_1.student_id3 as c2, 
                  ref_2.ttt as c3, 
                  ref_2.ttt as c4
                from 
                  students3 as ref_2
                where (1<>1)) then ref_1.student_id2 else ref_1.student_id2 end
            ) 
        or ((1=1)))
where ((VALUES
-- 893920964
(
        subq_0.c11) %
-- 1129566413
 ref_1.student_id) 
    and (null <>
-- 711845894
 ref_1.student_id3)) 
  and (subq_0.c14 &&
-- 327254586
 subq_0.c13)