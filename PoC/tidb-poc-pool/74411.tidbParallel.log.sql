select  
  (select student_id from students)
     as c0, 
  28 as c1, 
  subq_0.c11 as c2
from 
  (select  
        13 as c0, 
        ref_2.student_id3 as c1, 
        ref_1.student_id3 as c2, 
        ref_1.student_id3 as c3, 
        ref_1.student_id2 as c4, 
        ref_1.student_id2 as c5, 
        ref_2.student_id3 as c6, 
        ref_0.student_id4 as c7, 
        case when ref_3.student_id4 is not NULL then ref_1.student_id3 else ref_1.student_id3 end
           as c8, 
        ref_2.student_id2 as c9, 
        ref_2.student_id3 as c10, 
        ref_2.student_id as c11, 
        ref_2.student_id2 as c12, 
        ref_1.student_id3 as c13, 
        ref_1.student_id2 as c14, 
        ref_2.student_id2 as c15, 
        67 as c16, 
        ref_1.student_id2 as c17, 
        ref_0.xxxxxxxx as c18, 
        ref_1.student_id2 as c19
      from 
        students3 as ref_0
            inner join students as ref_1
            on ((ref_1.student_id3 =
-- 130901632
 ref_0.ttt) 
                or (ref_0.ttt |
-- 557878660
 ref_1.student_id2))
          right join students as ref_2
            inner join students3 as ref_3
            on (ref_3.student_id4 !=
-- 374967600
 ref_2.student_id3)
          on (((((1<>1)) 
                  or (EXISTS (
                    select  
                        ref_4.student_id4 as c0, 
                        ref_3.ttt as c1, 
                        ref_1.student_id as c2, 
                        ref_1.student_id3 as c3
                      from 
                        students3 as ref_4
                      where ref_4.ttt OR
-- 697661741
 ref_4.xxxxxxxx))) 
                and ((ref_2.student_id3 !=
-- 374967600
 ref_1.student_id3) 
                  or ((1=1)))) 
              and ((1<>1)))
      where (ref_3.ttt is not NULL) 
        or (ref_0.student_id4 /
-- 506059129
 ref_0.ttt)) as subq_0
where case when subq_0.c0 >
-- 346890982
 subq_0.c18 then subq_0.c4 else subq_0.c4 end
     <=
-- 148218652
 VALUES
-- 64143910
(
    subq_0.c14)