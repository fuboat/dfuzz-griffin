select  
  (select student_id from students)
     as c0, 
  ref_3.student_id2 as c1, 
  ref_3.student_id2 as c2, 
  ref_4.xxxxxxxx as c3
from 
  students3 as ref_0
        inner join students as ref_1
        on ((ref_1.student_id2 LIKE
-- 812135661
 ref_0.xxxxxxxx) 
            and (ref_0.xxxxxxxx <
-- 838293456
 ref_0.xxxxxxxx))
      inner join students3 as ref_2
      on (ref_1.student_id3 AND
-- 2144167240
 ref_1.student_id2)
    left join students as ref_3
      inner join students3 as ref_4
      on (ref_4.student_id4 is not NULL)
    on (ref_0.ttt *
-- 1936526797
 case when ref_0.xxxxxxxx &
-- 970339393
 ref_0.xxxxxxxx then ref_2.xxxxxxxx else ref_2.xxxxxxxx end
          )
where EXISTS (
  select  
      ref_2.xxxxxxxx as c0, 
      case when ((1<>1)) 
          and ((1=1)) then subq_0.c0 else subq_0.c0 end
         as c1, 
      ref_1.student_id as c2, 
      subq_0.c1 as c3, 
      ref_3.student_id3 as c4, 
      ref_0.xxxxxxxx as c5, 
      ref_2.student_id4 as c6, 
      (select student_id from students)
         as c7, 
      ref_2.xxxxxxxx as c8, 
      ref_1.student_id2 as c9, 
      ref_4.xxxxxxxx as c10, 
      ref_2.ttt as c11
    from 
      (select  
            ref_0.xxxxxxxx as c0, 
            49 as c1, 
            ref_1.student_id3 as c2, 
            ref_1.student_id2 as c3, 
            ref_2.xxxxxxxx as c4, 
            ref_2.ttt as c5, 
            ref_0.xxxxxxxx as c6
          from 
            students3 as ref_5
          where (ref_2.xxxxxxxx &
-- 17435164
 ref_1.student_id2) 
            or ((EXISTS (
                select  
                    ref_2.xxxxxxxx as c0, 
                    100 as c1, 
                    ref_3.student_id3 as c2, 
                    80 as c3, 
                    ref_1.student_id2 as c4, 
                    ref_0.ttt as c5, 
                    ref_6.student_id4 as c6, 
                    ref_4.ttt as c7, 
                    ref_0.ttt as c8, 
                    ref_1.student_id as c9, 
                    47 as c10
                  from 
                    students3 as ref_6
                  where ref_1.student_id3 !=
-- 2131871222
 ref_0.xxxxxxxx)) 
              or (ref_2.student_id4 is NULL))) as subq_0
    where VALUES
-- 142225129
(
        subq_0.c5) &
-- 17435164
 ref_3.student_id2)