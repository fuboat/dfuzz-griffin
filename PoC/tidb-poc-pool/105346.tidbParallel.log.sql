select  
  case when ((subq_0.c11 &&
-- 187486083
 subq_0.c14) 
        and (subq_0.c27 <=
-- 1143534619
 subq_0.c27)) 
      and ((subq_0.c14 <
-- 570219457
 subq_0.c27) 
        or (subq_0.c33 /
-- 705933122
 subq_0.c27)) then subq_0.c26 else subq_0.c26 end
     as c0, 
  GREATEST
-- 2031096523
(
    (select xxxxxxxx from students3)
      ,
    subq_0.c27) as c1, 
  subq_0.c5 as c2, 
  case when subq_0.c14 AND
-- 933633334
 subq_0.c27 then subq_0.c13 else subq_0.c13 end
     as c3, 
  subq_0.c24 as c4, 
  (select student_id3 from students)
     as c5
from 
  (select  
        ref_3.student_id as c0, 
        90 as c1, 
        ref_0.student_id as c2, 
        29 as c3, 
        ref_1.student_id3 as c4, 
        ref_0.student_id3 as c5, 
        case when (null !=
-- 1839702201
 (select ttt from students3)
                ) 
            and (((select ttt from students3)
                   >
-- 1483911023
 (select ttt from students3)
                  ) 
              or ((select xxxxxxxx from students3)
                   =
-- 620035573
 null)) then ref_2.student_id2 else ref_2.student_id2 end
           as c6, 
        ref_3.student_id2 as c7, 
        ref_0.student_id3 as c8, 
        ref_0.student_id3 as c9, 
        ref_0.student_id2 as c10, 
        ref_1.student_id3 as c11, 
        ref_1.student_id3 as c12, 
        ref_2.student_id3 as c13, 
        (select xxxxxxxx from students3)
           as c14, 
        ref_3.student_id2 as c15, 
        ref_2.student_id as c16, 
        ref_1.student_id2 as c17, 
        case when (1<>1) then ref_1.student_id3 else ref_1.student_id3 end
           as c18, 
        ref_3.student_id3 as c19, 
        ref_1.student_id as c20, 
        ref_3.student_id2 as c21, 
        ref_2.student_id3 as c22, 
        ref_2.student_id2 as c23, 
        (select student_id2 from students)
           as c24, 
        ref_3.student_id3 as c25, 
        ref_2.student_id3 as c26, 
        atan2
-- 210354584
(
          null,
          ref_1.student_id2) as c27, 
        ref_2.student_id3 as c28, 
        ref_1.student_id3 as c29, 
        ref_2.student_id3 as c30, 
        ref_2.student_id3 as c31, 
        ref_0.student_id2 as c32, 
        ref_3.student_id2 as c33, 
        ref_1.student_id as c34, 
        ref_0.student_id as c35
      from 
        students as ref_0
              left join students as ref_1
              on (ref_0.student_id3 = ref_1.student_id )
            right join students as ref_2
            on (ref_1.student_id = ref_2.student_id )
          left join students as ref_3
          on (null &
-- 1380189259
 (select xxxxxxxx from students3)
                )
      where VALUES
-- 1814033174
(
          ref_3.student_id3) <=
-- 1136442324
 ref_3.student_id2) as subq_0
where subq_0.c27 MOD
-- 538374954
 subq_0.c15