select  
  ref_9.xxxxxxxx as c0, 
  ref_8.ttt as c1, 
  (select student_id2 from students)
     as c2, 
  case when ref_6.student_id3 is not NULL then ref_4.student_id else ref_4.student_id end
     as c3, 
  ref_7.ttt as c4, 
  ref_7.ttt as c5
from 
  students3 as ref_0
            inner join students3 as ref_1
            on (ref_1.student_id4 %
-- 137806862
 ref_0.xxxxxxxx)
          inner join students3 as ref_2
            right join students3 as ref_3
              right join students as ref_4
              on (ref_3.student_id4 = ref_4.student_id )
            on (ref_2.ttt = ref_3.ttt )
          on (ref_3.xxxxxxxx ||
-- 1941727088
 ref_0.ttt)
        inner join students3 as ref_5
        on (ref_3.xxxxxxxx !=
-- 2145174067
 ref_3.student_id4)
      inner join students as ref_6
        left join students3 as ref_7
        on (ref_6.student_id = ref_7.student_id4 )
      on (ref_4.student_id *
-- 289700723
 ref_3.ttt)
    right join students3 as ref_8
      inner join students3 as ref_9
      on (EXISTS (
          select  
              ref_9.student_id4 as c0, 
              ref_10.student_id3 as c1, 
              ref_9.student_id4 as c2, 
              ref_8.xxxxxxxx as c3, 
              ref_8.student_id4 as c4, 
              ref_9.student_id4 as c5, 
              ref_8.xxxxxxxx as c6, 
              ref_10.student_id3 as c7, 
              ref_10.student_id2 as c8
            from 
              students as ref_10
            where 1 <=
-- 188213258
 66))
    on (VALUES
-- 1594643385
(
          ref_1.ttt) <
-- 1398295499
 ref_7.xxxxxxxx)
where case when (ref_6.student_id2 <>
-- 1850952926
 ref_2.ttt) 
      or (ref_9.xxxxxxxx <>
-- 1562402336
 ref_5.xxxxxxxx) then ref_8.xxxxxxxx else ref_8.xxxxxxxx end
     <>
-- 1065103348
 UCASE
-- 893623017
(
    ref_1.student_id4)