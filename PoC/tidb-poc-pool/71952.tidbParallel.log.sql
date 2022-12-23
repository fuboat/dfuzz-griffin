select  
  subq_0.c3 as c0
from 
  (select  
        ref_7.student_id2 as c0, 
        ref_0.ttt as c1, 
        ref_4.student_id2 as c2, 
        ref_6.ttt as c3, 
        ref_6.ttt as c4, 
        ref_3.xxxxxxxx as c5, 
        (select student_id from students)
           as c6, 
        ref_0.student_id4 as c7
      from 
        students3 as ref_0
            left join students as ref_1
                  inner join students as ref_2
                  on (ref_1.student_id = ref_2.student_id )
                right join students3 as ref_3
                on (ref_1.student_id2 = ref_3.student_id4 )
              right join students as ref_4
                right join students as ref_5
                  inner join students3 as ref_6
                  on (ref_5.student_id = ref_6.student_id4 )
                on ((1=1))
              on (ref_4.student_id2 &&
-- 2038862014
 ref_5.student_id3)
            on (ref_4.student_id3 =
-- 444278946
 ref_0.xxxxxxxx)
          left join students as ref_7
          on (ref_6.ttt <=
-- 557465977
 ref_6.xxxxxxxx)
      where ref_6.ttt <=
-- 1566589325
 ref_5.student_id2) as subq_0
where VALUES
-- 660271809
(
    subq_0.c6) =
-- 1629387908
 case when subq_0.c5 %
-- 327350406
 subq_0.c1 then subq_0.c5 else subq_0.c5 end
    