select  
  case when EXISTS (
      select  
          subq_0.c9 as c0, 
          ref_4.student_id3 as c1, 
          subq_0.c3 as c2, 
          (select student_id from students)
             as c3, 
          ref_4.student_id as c4, 
          21 as c5, 
          ref_4.student_id as c6, 
          subq_0.c9 as c7
        from 
          students as ref_4
        where subq_0.c8 is not NULL) then subq_0.c1 else subq_0.c1 end
     as c0
from 
  (select  
        ref_2.xxxxxxxx as c0, 
        ref_0.student_id4 as c1, 
        ref_1.student_id4 as c2, 
        ref_0.ttt as c3, 
        case when (ref_3.student_id XOR
-- 478034945
 ref_3.student_id) 
            and ((ref_0.xxxxxxxx !=
-- 233665123
 ref_3.student_id2) 
              or ((1<>1))) then ref_2.xxxxxxxx else ref_2.xxxxxxxx end
           as c4, 
        ref_3.student_id as c5, 
        ref_0.ttt as c6, 
        ref_0.xxxxxxxx as c7, 
        ref_3.student_id as c8, 
        ref_2.student_id4 as c9, 
        ref_1.xxxxxxxx as c10
      from 
        students3 as ref_0
              left join students3 as ref_1
              on (ref_0.ttt &
-- 1374344043
 ref_0.xxxxxxxx)
            left join students3 as ref_2
            on ((1<>1))
          right join students as ref_3
          on (ref_2.student_id4 = ref_3.student_id )
      where ref_3.student_id3 is NULL) as subq_0
where VALUES
-- 962564682
(
    subq_0.c3) ||
-- 216588711
 subq_0.c2