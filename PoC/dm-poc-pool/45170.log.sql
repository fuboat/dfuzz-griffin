select  
  ref_1.student_id4 as c0, 
  case when ref_0.student_id2 <
-- 424238335
 (select student_id from students)
         then ref_6.student_id3 else ref_6.student_id3 end
     as c1, 
  ref_1.xxxxxxxx as c2, 
  case when ref_2.student_id <>
-- 1649760492
 ref_5.student_id4 then case when ref_6.student_id2 LIKE
-- 1102520059
 ref_1.xxxxxxxx then ref_5.xxxxxxxx else ref_5.xxxxxxxx end
       else case when ref_6.student_id2 LIKE
-- 1102520059
 ref_1.xxxxxxxx then ref_5.xxxxxxxx else ref_5.xxxxxxxx end
       end
     as c3, 
  ref_6.student_id3 as c4, 
  ref_6.student_id3 as c5, 
  ref_0.student_id as c6, 
  ref_0.student_id2 as c7, 
  ref_0.student_id2 as c8, 
  ref_6.student_id as c9
from 
  students as ref_0
      inner join students3 as ref_1
          inner join students as ref_2
            inner join students3 as ref_3
            on ((select student_id4 from students3)
                   is NULL)
          on (ref_3.xxxxxxxx is NULL)
        left join students as ref_4
        on (ref_1.student_id4 = ref_4.student_id )
      on ((1=1))
    inner join students3 as ref_5
      inner join students as ref_6
        inner join students as ref_7
        on (ref_6.student_id3 = ref_7.student_id )
      on (ref_5.student_id4 = ref_7.student_id )
    on (ref_0.student_id2 = ref_5.student_id4 )
where ref_2.student_id ==
-- 1189641421
 ref_1.student_id4