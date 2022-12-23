select  
  subq_0.c0 as c0
from 
  (select  
        ref_2.student_id2 as c0
      from 
        students3 as ref_0
              right join students as ref_1
              on (ref_0.ttt |
-- 657994585
 ref_0.ttt)
            right join students as ref_2
            on (ref_1.student_id2 <=
-- 2111080261
 ref_2.student_id2)
          left join students as ref_3
          on (ref_0.ttt %
-- 1813284967
 null)
      where (ref_2.student_id2 %
-- 299872531
 VALUES
-- 664078259
(
            ref_0.ttt)) 
        or ((EXISTS (
            select  
                ref_4.ttt as c0, 
                ref_1.student_id3 as c1, 
                ref_2.student_id as c2, 
                ref_2.student_id as c3, 
                ref_3.student_id as c4, 
                ref_2.student_id3 as c5, 
                ref_1.student_id as c6, 
                ref_3.student_id3 as c7
              from 
                students3 as ref_4
              where ((ref_4.xxxxxxxx |
-- 169916240
 66) 
                  or (ref_4.ttt <=
-- 614650272
 ref_4.ttt)) 
                and (null =
-- 1406067367
 ref_0.xxxxxxxx))) 
          and ((ref_0.xxxxxxxx OR
-- 1772054180
 ref_0.ttt) 
            or (ref_0.xxxxxxxx LIKE
-- 1057256109
 ref_0.xxxxxxxx)))) as subq_0
where EXISTS (
  select  
      ref_5.ttt as c0, 
      ref_5.student_id4 as c1, 
      subq_0.c0 as c2, 
      subq_1.c14 as c3, 
      ref_5.xxxxxxxx as c4, 
      (select xxxxxxxx from students3)
         as c5, 
      subq_0.c0 as c6, 
      6 as c7, 
      ref_5.xxxxxxxx as c8, 
      ref_5.student_id4 as c9, 
      (select student_id2 from students)
         as c10, 
      subq_1.c13 as c11, 
      subq_0.c0 as c12, 
      ref_5.xxxxxxxx as c13
    from 
      students3 as ref_5
        left join (select  
              subq_0.c0 as c0, 
              100 as c1, 
              55 as c2, 
              ref_6.ttt as c3, 
              ref_6.ttt as c4, 
              ref_6.student_id4 as c5, 
              subq_0.c0 as c6, 
              22 as c7, 
              subq_0.c0 as c8, 
              ref_6.xxxxxxxx as c9, 
              subq_0.c0 as c10, 
              subq_0.c0 as c11, 
              subq_0.c0 as c12, 
              subq_0.c0 as c13, 
              subq_0.c0 as c14
            from 
              students3 as ref_6
            where (ref_6.xxxxxxxx <
-- 941353885
 ref_6.xxxxxxxx) 
              or ((select student_id from students)
                   ^
-- 991156615
 ref_6.xxxxxxxx)) as subq_1
        on (subq_1.c4 !=
-- 532966009
 subq_1.c4)
    where subq_1.c4 =
-- 868449659
 ref_5.xxxxxxxx)