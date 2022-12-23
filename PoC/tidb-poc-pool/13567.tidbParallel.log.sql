select  
  subq_0.c6 as c0
from 
  (select  
          ref_0.student_id3 as c0, 
          ref_0.student_id3 as c1, 
          ref_0.student_id2 as c2, 
          ref_0.student_id as c3, 
          ref_0.student_id2 as c4, 
          86 as c5, 
          ref_0.student_id3 as c6
        from 
          students as ref_0
        where (((1<>1)) 
            and (ref_0.student_id OR
-- 1364979800
 ref_0.student_id)) 
          or ((1=1))) as subq_0
    right join students3 as ref_1
          inner join students3 as ref_2
          on (ref_1.student_id4 = ref_2.student_id4 )
        right join students as ref_3
          left join students as ref_4
          on (ref_3.student_id3 = ref_4.student_id )
        on (ref_2.xxxxxxxx ||
-- 1064140466
 ref_2.ttt)
      left join students3 as ref_5
        right join students as ref_6
        on (ref_5.student_id4 <=
-- 1226497232
 ref_5.xxxxxxxx)
      on (ref_5.ttt ^
-- 750447047
 ref_4.student_id)
    on (ref_2.xxxxxxxx is not NULL)
where VALUES
-- 1143961847
(
    ref_2.ttt) !=
-- 155560727
 ref_1.ttt