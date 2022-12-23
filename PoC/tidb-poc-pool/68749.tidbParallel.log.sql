select  
  subq_0.c9 as c0, 
  subq_0.c10 as c1, 
  subq_0.c11 as c2, 
  subq_0.c8 as c3, 
  subq_0.c2 as c4, 
  subq_0.c6 as c5, 
  (select student_id3 from students)
     as c6, 
  subq_0.c3 as c7, 
  subq_0.c6 as c8
from 
  (select  
        ref_6.ttt as c0, 
        ref_2.student_id3 as c1, 
        ref_2.student_id2 as c2, 
        ref_1.student_id3 as c3, 
        ref_4.ttt as c4, 
        ref_1.student_id as c5, 
        case when (1=1) then 28 else 28 end
           as c6, 
        ref_5.xxxxxxxx as c7, 
        ref_2.student_id2 as c8, 
        ref_2.student_id3 as c9, 
        54 as c10, 
        ref_1.student_id as c11, 
        ref_4.student_id4 as c12, 
        ref_2.student_id as c13, 
        ref_0.student_id2 as c14, 
        ref_6.xxxxxxxx as c15
      from 
        students as ref_0
            left join students as ref_1
              left join students as ref_2
              on ((1=1))
            on (null <
-- 740759355
 null)
          inner join students3 as ref_3
            inner join students3 as ref_4
              inner join students3 as ref_5
                  inner join students3 as ref_6
                  on (ref_5.ttt AND
-- 1415505363
 ref_5.student_id4)
                right join students3 as ref_7
                  left join students3 as ref_8
                  on (ref_7.ttt !=
-- 1804289383
 ref_7.ttt)
                on (ref_8.xxxxxxxx &&
-- 327254586
 ref_6.student_id4)
              on ((EXISTS (
                    select  
                        ref_5.ttt as c0, 
                        ref_5.student_id4 as c1, 
                        ref_7.xxxxxxxx as c2, 
                        ref_8.student_id4 as c3, 
                        ref_8.xxxxxxxx as c4, 
                        ref_9.student_id3 as c5, 
                        ref_4.student_id4 as c6, 
                        ref_8.ttt as c7
                      from 
                        students as ref_9
                      where (1<>1))) 
                  or ((ref_6.student_id4 <>
-- 1967681095
 ref_6.ttt) 
                    and ((1<>1))))
            on ((1=1))
          on (null <=
-- 1665947468
 ref_2.student_id)
      where (ref_5.ttt %
-- 1059961393
 VALUES
-- 1028676782
(
            ref_6.ttt)) 
        or ((ref_4.student_id4 |
-- 1338299904
 ref_5.xxxxxxxx) 
          or (EXISTS (
            select  
                ref_10.student_id2 as c0, 
                ref_2.student_id as c1, 
                ref_1.student_id2 as c2, 
                ref_6.xxxxxxxx as c3, 
                ref_5.student_id4 as c4
              from 
                students as ref_10
              where (1=1))))) as subq_0
where (1=1)