select  
  ref_6.student_id as c0, 
  subq_0.c1 as c1, 
  ref_7.student_id3 as c2, 
  subq_0.c8 as c3, 
  ref_1.student_id2 as c4, 
  subq_0.c3 as c5
from 
  (select  
            37 as c0, 
            ref_0.student_id as c1, 
            ref_0.student_id3 as c2, 
            ref_0.student_id3 as c3, 
            ref_0.student_id2 as c4, 
            ref_0.student_id as c5, 
            ref_0.student_id as c6, 
            45 as c7, 
            ref_0.student_id as c8, 
            ref_0.student_id3 as c9, 
            5 as c10, 
            ref_0.student_id3 as c11, 
            ref_0.student_id as c12, 
            ref_0.student_id3 as c13, 
            ref_0.student_id3 as c14, 
            ref_0.student_id2 as c15, 
            ref_0.student_id3 as c16, 
            (select student_id from students)
               as c17, 
            ref_0.student_id2 as c18
          from 
            students as ref_0
          where (ref_0.student_id3 >
-- 717637040
 null) 
            and ((select xxxxxxxx from students3)
                 ||
-- 1638401657
 ref_0.student_id3)) as subq_0
      left join students as ref_1
        inner join students3 as ref_2
        on (((1<>1)) 
            and (ref_2.xxxxxxxx XOR
-- 1942973942
 ref_1.student_id3))
      on (ref_2.xxxxxxxx ^
-- 799009241
 ref_2.ttt)
    left join students as ref_3
            right join students as ref_4
            on ((null |
-- 1007378125
 (select xxxxxxxx from students3)
                    ) 
                or ((select xxxxxxxx from students3)
                     ^
-- 790104068
 ref_3.student_id))
          inner join students as ref_5
          on (null !=
-- 650376838
 ref_5.student_id)
        left join students as ref_6
        on (ref_5.student_id !=
-- 1098526873
 ref_4.student_id3)
      right join students as ref_7
      on ((select ttt from students3)
             &&
-- 2112528260
 null)
    on (ref_1.student_id = ref_7.student_id )
where VALUES
-- 1882417411
(
    ref_2.ttt) =
-- 1469703419
 ref_2.ttt