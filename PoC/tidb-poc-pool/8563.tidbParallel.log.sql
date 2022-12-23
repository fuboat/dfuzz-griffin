select  
  ref_2.student_id4 as c0, 
  case when EXISTS (
      select  
          case when (ref_3.ttt OR
-- 2066529547
 ref_3.ttt) 
              and (ref_1.student_id OR
-- 1255277889
 ref_2.student_id4) then ref_3.student_id4 else ref_3.student_id4 end
             as c0, 
          ref_2.ttt as c1, 
          ref_2.xxxxxxxx as c2, 
          ref_1.student_id2 as c3, 
          ref_3.ttt as c4, 
          30 as c5, 
          ref_1.student_id2 as c6, 
          ref_1.student_id3 as c7, 
          ref_2.ttt as c8
        from 
          students3 as ref_3
        where (1<>1)) then subq_0.c0 else subq_0.c0 end
     as c1, 
  subq_0.c0 as c2
from 
  (select  
          ref_0.student_id3 as c0, 
          ref_0.student_id3 as c1
        from 
          students as ref_0
        where ref_0.student_id3 XOR
-- 2057713583
 null) as subq_0
    left join students as ref_1
      inner join students3 as ref_2
      on (ref_1.student_id3 is NULL)
    on (subq_0.c1 = ref_1.student_id )
where VALUES
-- 1258169469
(
    ref_2.xxxxxxxx) <
-- 1307137186
 ref_2.student_id4