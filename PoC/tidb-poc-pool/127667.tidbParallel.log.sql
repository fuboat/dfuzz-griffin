select  
  case when subq_0.c8 &&
-- 1892066601
 case when (select student_id from students)
             >=
-- 1137949908
 49 then subq_0.c7 else subq_0.c7 end
         then 13 else 13 end
     as c0, 
  subq_0.c3 as c1
from 
  (select  
        ref_3.student_id as c0, 
        ref_5.student_id2 as c1, 
        ref_4.ttt as c2, 
        ref_6.student_id3 as c3, 
        ref_0.xxxxxxxx as c4, 
        ref_0.student_id4 as c5, 
        ref_0.xxxxxxxx as c6, 
        ref_4.ttt as c7, 
        ref_2.ttt as c8, 
        ref_1.student_id2 as c9, 
        ref_1.student_id2 as c10, 
        ref_1.student_id3 as c11, 
        ref_5.student_id3 as c12
      from 
        students3 as ref_0
              inner join students as ref_1
                right join students3 as ref_2
                on (ref_2.student_id4 >=
-- 1137949908
 ref_1.student_id2)
              on (ref_0.ttt ||
-- 151519934
 ref_1.student_id2)
            inner join students as ref_3
                left join students3 as ref_4
                on ((1<>1))
              inner join students as ref_5
              on (((1=1)) 
                  or (ref_5.student_id2 <
-- 968338082
 ref_4.xxxxxxxx))
            on ((1=1))
          left join students as ref_6
          on (ref_2.ttt <
-- 480298490
 ref_0.xxxxxxxx)
      where EXISTS (
        select  
            ref_1.student_id2 as c0, 
            ref_4.ttt as c1, 
            ref_4.ttt as c2, 
            ref_7.student_id as c3
          from 
            students as ref_7
          where ref_1.student_id2 >
-- 882160379
 ref_2.xxxxxxxx)) as subq_0
where coalesce(VALUES
-- 1517358825
(
      subq_0.c4),
    case when (1=1) then 50 else 50 end
      ) <=
-- 434248626
 subq_0.c2