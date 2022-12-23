select  
  subq_0.c2 as c0, 
  subq_0.c0 as c1, 
  subq_0.c2 as c2, 
  subq_0.c2 as c3, 
  subq_0.c5 as c4
from 
  (select  
        ref_2.ttt as c0, 
        ref_2.student_id4 as c1, 
        ref_0.student_id3 as c2, 
        ref_1.student_id4 as c3, 
        (select student_id3 from students)
           as c4, 
        ref_2.student_id4 as c5
      from 
        students as ref_0
            left join students3 as ref_1
            on ((select ttt from students3)
                   XOR
-- 58974267
 ref_0.student_id)
          inner join students3 as ref_2
          on (ref_2.ttt !=
-- 240738543
 ref_0.student_id2)
      where EXISTS (
        select  
            ref_1.student_id4 as c0, 
            ref_3.ttt as c1, 
            ref_2.xxxxxxxx as c2, 
            ref_1.xxxxxxxx as c3, 
            ref_4.xxxxxxxx as c4, 
            ref_5.student_id2 as c5, 
            ref_5.student_id3 as c6, 
            ref_2.ttt as c7, 
            ref_3.student_id4 as c8, 
            ref_0.student_id3 as c9, 
            ref_3.xxxxxxxx as c10, 
            ref_1.student_id4 as c11
          from 
            students3 as ref_3
                inner join students3 as ref_4
                on (ref_3.student_id4 = ref_4.student_id4 )
              left join students as ref_5
              on (ref_2.ttt &&
-- 116612849
 ref_2.xxxxxxxx)
          where ref_3.student_id4 ^
-- 1440489911
 ref_4.ttt)) as subq_0
where (((subq_0.c4 <>
-- 632236820
 (select ttt from students3)
          ) 
      or (subq_0.c3 <
-- 1674286585
 VALUES
-- 449338207
(
          subq_0.c1))) 
    or ((EXISTS (
        select  
            subq_0.c4 as c0
          from 
            students as ref_6
          where (1=1))) 
      and (((select xxxxxxxx from students3)
             &
-- 1217568547
 JSON_KEYS
-- 641545301
(
            subq_0.c0,
            null)) 
        or (subq_0.c2 &
-- 695630512
 compress
-- 473798213
(
            subq_0.c0))))) 
  or (ATAN2
-- 663525443
(
      case when subq_0.c4 is NULL then null else null end
        ,
      subq_0.c0) XOR
-- 1215817075
 subq_0.c0)