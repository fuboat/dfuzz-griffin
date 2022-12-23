select  
  ref_6.xxxxxxxx as c0, 
  ref_2.student_id4 as c1, 
  ref_4.student_id3 as c2, 
  ref_6.xxxxxxxx as c3, 
  ref_5.student_id4 as c4, 
  ref_6.xxxxxxxx as c5, 
  case when ref_6.ttt &&
-- 959997301
 ref_2.xxxxxxxx then (select ttt from students3)
       else (select ttt from students3)
       end
     as c6, 
  ref_3.student_id3 as c7, 
  ref_8.student_id2 as c8
from 
  students as ref_0
          left join students as ref_1
              inner join students3 as ref_2
              on ((select student_id4 from students3)
                     is NULL)
            left join students as ref_3
            on ((select student_id from students)
                   is NULL)
          on (ref_2.xxxxxxxx ^
-- 1858504292
 ref_2.ttt)
        inner join students as ref_4
            right join students3 as ref_5
            on ((1=1))
          inner join students3 as ref_6
          on (ref_6.xxxxxxxx /
-- 1875335928
 null)
        on (ref_6.ttt *
-- 1409959708
 ref_5.xxxxxxxx)
      inner join students as ref_7
      on (ref_4.student_id = ref_7.student_id )
    left join students as ref_8
    on (((1<>1)) 
        and (ref_3.student_id3 >
-- 882160379
 ref_5.xxxxxxxx))
where (ref_4.student_id2 <=
-- 705178736
 case when DATE_FORMAT
-- 753959819
(
          ref_5.ttt,
          (select student_id4 from students3)
            ) >=
-- 1137949908
 ref_3.student_id then ref_5.ttt else ref_5.ttt end
      ) 
  and (case when ref_6.xxxxxxxx <=
-- 619290071
 ref_2.xxxxxxxx then ref_2.ttt else ref_2.ttt end
       >=
-- 1737518944
 VALUES
-- 662536258
(
      ref_1.student_id3))