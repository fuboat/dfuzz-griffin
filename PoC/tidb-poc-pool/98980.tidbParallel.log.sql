select  
  ref_0.ttt as c0, 
  ref_2.student_id4 as c1, 
  49 as c2, 
  ref_0.ttt as c3, 
  ref_2.student_id4 as c4, 
  case when ref_0.ttt ^
-- 484763967
 ref_1.student_id4 then ref_1.xxxxxxxx else ref_1.xxxxxxxx end
     as c5, 
  ref_0.ttt as c6, 
  ref_0.xxxxxxxx as c7, 
  ref_0.ttt as c8, 
  ref_2.ttt as c9, 
  (select student_id3 from students)
     as c10
from 
  students3 as ref_0
      right join students3 as ref_1
      on ((1<>1))
    inner join students3 as ref_2
    on (ref_1.xxxxxxxx = ref_2.xxxxxxxx )
where EXISTS (
  select distinct 
      case when ref_0.xxxxxxxx ^
-- 65934396
 ref_2.ttt then ref_8.ttt else ref_8.ttt end
         as c0
    from 
      students as ref_3
        left join students3 as ref_4
              inner join students as ref_5
                right join students3 as ref_6
                on ((1<>1))
              on ((select student_id from students)
                     <=
-- 2106356264
 ref_6.student_id4)
            inner join students as ref_7
            on ((ref_1.xxxxxxxx !=
-- 1338620985
 ref_0.xxxxxxxx) 
                or (ref_6.xxxxxxxx MOD
-- 1765097602
 ref_2.xxxxxxxx))
          inner join students3 as ref_8
          on (ref_2.xxxxxxxx <>
-- 691276274
 ref_7.student_id3)
        on (ref_5.student_id2 !=
-- 1970996743
 ref_8.xxxxxxxx)
    where VALUES
-- 584350766
(
        ref_7.student_id2) !=
-- 1831265917
 ref_4.student_id4)