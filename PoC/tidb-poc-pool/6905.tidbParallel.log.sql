select  
  subq_0.c0 as c0
from 
  students3 as ref_0
    left join (select  
          ref_1.ttt as c0, 
          ref_6.student_id3 as c1, 
          (select student_id2 from students)
             as c2, 
          ref_5.student_id as c3, 
          ref_5.student_id as c4, 
          ref_2.student_id3 as c5, 
          ref_6.student_id2 as c6, 
          ref_2.student_id as c7, 
          ref_4.student_id3 as c8, 
          ref_5.student_id2 as c9, 
          ref_2.student_id2 as c10, 
          ref_1.ttt as c11, 
          ref_3.student_id4 as c12, 
          ref_1.xxxxxxxx as c13, 
          ref_6.student_id2 as c14, 
          case when ref_3.xxxxxxxx ^
-- 786039021
 ref_3.xxxxxxxx then ref_6.student_id else ref_6.student_id end
             as c15
        from 
          students3 as ref_1
            inner join students as ref_2
              inner join students3 as ref_3
                  right join students as ref_4
                  on (ref_3.student_id4 is not NULL)
                right join students as ref_5
                  left join students as ref_6
                  on (null /
-- 1626276121
 (select xxxxxxxx from students3)
                        )
                on ((ref_3.ttt &&
-- 1330573317
 ref_3.ttt) 
                    or ((1=1)))
              on (ref_3.ttt MOD
-- 410409117
 ref_3.ttt)
            on (ref_1.student_id4 = ref_5.student_id )
        where EXISTS (
          select  
              ref_1.student_id4 as c0, 
              ref_1.ttt as c1, 
              ref_7.student_id2 as c2, 
              ref_2.student_id as c3, 
              ref_6.student_id3 as c4, 
              ref_1.student_id4 as c5, 
              ref_5.student_id3 as c6, 
              ref_2.student_id as c7, 
              (select student_id from students)
                 as c8, 
              20 as c9, 
              92 as c10, 
              ref_3.student_id4 as c11, 
              ref_1.ttt as c12, 
              ref_2.student_id2 as c13, 
              ref_7.student_id3 as c14, 
              ref_7.student_id as c15, 
              ref_6.student_id2 as c16, 
              ref_1.ttt as c17, 
              ref_2.student_id as c18, 
              ref_5.student_id as c19, 
              (select student_id from students)
                 as c20, 
              ref_5.student_id as c21, 
              ref_4.student_id2 as c22, 
              ref_3.ttt as c23, 
              ref_3.student_id4 as c24, 
              ref_6.student_id3 as c25, 
              ref_4.student_id as c26, 
              ref_7.student_id2 as c27, 
              ref_2.student_id2 as c28, 
              ref_4.student_id as c29, 
              ref_1.ttt as c30, 
              ref_1.student_id4 as c31, 
              (select student_id3 from students)
                 as c32, 
              ref_6.student_id as c33, 
              ref_7.student_id2 as c34, 
              ref_2.student_id3 as c35
            from 
              students as ref_7
            where (select xxxxxxxx from students3)
                 is not NULL)) as subq_0
    on ((subq_0.c12 is NULL) 
        and ((1=1)))
where (VALUES
-- 146266066
(
      ref_0.ttt) <>
-- 588219756
 subq_0.c13) 
  or (ref_0.ttt is NULL)