select  
  subq_0.c0 as c0
from 
  (select  
        ref_5.student_id3 as c0, 
        ref_1.student_id3 as c1, 
        ref_3.ttt as c2, 
        ref_4.student_id as c3
      from 
        students3 as ref_0
            right join students as ref_1
              inner join students as ref_2
              on ((ref_1.student_id3 is not NULL) 
                  or ((select ttt from students3)
                       >=
-- 190445432
 ref_2.student_id2))
            on (ref_0.student_id4 = ref_1.student_id )
          left join students3 as ref_3
              inner join students as ref_4
              on ((1<>1))
            right join students as ref_5
              left join students3 as ref_6
              on ((((ref_5.student_id <=
-- 256004034
 ref_5.student_id2) 
                      or (ref_5.student_id3 ||
-- 1209004130
 (select student_id from students)
                          )) 
                    or (ref_5.student_id <
-- 898073077
 ref_6.xxxxxxxx)) 
                  or (ref_6.xxxxxxxx ^
-- 1498921849
 ref_5.student_id3))
            on ((1=1))
          on (ref_6.xxxxxxxx &&
-- 527083155
 ref_3.ttt)
      where ref_3.xxxxxxxx <=
-- 677013029
 ref_6.ttt) as subq_0
where subq_0.c2 |
-- 364480337
 VALUES
-- 1941110138
(
    subq_0.c3)