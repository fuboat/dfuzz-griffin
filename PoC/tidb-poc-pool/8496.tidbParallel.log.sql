select  
  subq_0.c1 as c0, 
  subq_0.c11 as c1
from 
  (select  
        ref_8.student_id4 as c0, 
        ref_0.ttt as c1, 
        ref_1.student_id3 as c2, 
        ref_2.xxxxxxxx as c3, 
        ref_1.student_id2 as c4, 
        ref_5.student_id4 as c5, 
        ref_6.student_id as c6, 
        ref_1.student_id2 as c7, 
        ref_6.student_id2 as c8, 
        ref_7.ttt as c9, 
        ref_5.student_id4 as c10, 
        ref_2.ttt as c11, 
        ref_4.student_id3 as c12, 
        case when (select ttt from students3)
               LIKE
-- 842217685
 ref_0.xxxxxxxx then ref_3.student_id else ref_3.student_id end
           as c13, 
        42 as c14, 
        ref_5.student_id4 as c15, 
        ref_3.student_id as c16, 
        ref_1.student_id3 as c17, 
        ref_0.ttt as c18, 
        ref_0.ttt as c19
      from 
        students3 as ref_0
              left join students as ref_1
                  inner join students3 as ref_2
                  on (57 is NULL)
                left join students as ref_3
                  inner join students as ref_4
                  on ((select ttt from students3)
                         >=
-- 418775270
 (select student_id4 from students3)
                        )
                on (ref_2.ttt *
-- 1630692812
 ref_2.ttt)
              on (ref_4.student_id3 XOR
-- 791018654
 ref_0.xxxxxxxx)
            right join students3 as ref_5
              left join students as ref_6
                inner join students3 as ref_7
                on (ref_7.ttt =
-- 346212866
 ref_7.ttt)
              on (((1<>1)) 
                  and ((ref_5.ttt <
-- 1333726965
 (select xxxxxxxx from students3)
                        ) 
                    or (ref_7.xxxxxxxx LIKE
-- 1543173172
 ref_7.student_id4)))
            on (ref_5.ttt |
-- 1005555898
 39)
          left join students3 as ref_8
          on (ref_5.ttt &&
-- 863351323
 ref_6.student_id2)
      where ref_0.ttt <=
-- 157840563
 (select ttt from students3)
          ) as subq_0
where subq_0.c3 <=
-- 177459948
 VALUES
-- 1650184072
(
    subq_0.c3)