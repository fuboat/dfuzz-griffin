select  
  98 as c0, 
  coalesce(subq_0.c10,
    subq_0.c3) as c1
from 
  (select  
        (select student_id4 from students3)
           as c0, 
        ref_4.student_id2 as c1, 
        36 as c2, 
        ref_1.student_id4 as c3, 
        ref_2.student_id2 as c4, 
        ref_4.student_id3 as c5, 
        ref_4.student_id3 as c6, 
        ref_1.xxxxxxxx as c7, 
        13 as c8, 
        ref_3.student_id3 as c9, 
        ref_1.student_id4 as c10, 
        (select student_id from students)
           as c11, 
        ref_0.student_id4 as c12, 
        ref_0.ttt as c13, 
        (select student_id from students)
           as c14, 
        ref_4.student_id as c15, 
        ref_3.student_id2 as c16, 
        VALUES
-- 1058434097
(
          ref_1.ttt) as c17, 
        ref_5.student_id2 as c18, 
        ref_6.student_id as c19
      from 
        students3 as ref_0
            right join students3 as ref_1
              inner join students as ref_2
                  left join students as ref_3
                  on (ref_2.student_id3 <>
-- 1089763596
 ref_2.student_id2)
                left join students as ref_4
                  inner join students as ref_5
                  on (null !=
-- 141399827
 (select xxxxxxxx from students3)
                        )
                on ((select ttt from students3)
                       *
-- 98666793
 (select ttt from students3)
                      )
              on (43 is NULL)
            on (ref_0.xxxxxxxx &
-- 116612849
 ref_3.student_id3)
          inner join students as ref_6
          on (ref_1.ttt &&
-- 1075762849
 ref_1.xxxxxxxx)
      where ((1<>1)) 
        or ((ref_4.student_id2 is NULL) 
          or ((1<>1)))) as subq_0
where subq_0.c7 &
-- 116612849
 ABS
-- 1997466894
(
    subq_0.c17)