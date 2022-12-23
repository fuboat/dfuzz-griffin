select  
  subq_1.c0 as c0, 
  subq_0.c0 as c1
from 
  (select  
            ref_0.student_id2 as c0
          from 
            students as ref_0
          where ref_0.student_id is not NULL) as subq_0
      inner join students as ref_1
      on ((ref_1.student_id3 <>
-- 638422090
 (select ttt from students3)
              ) 
          or ((ref_1.student_id3 ||
-- 1464415775
 ref_1.student_id3) 
            and (ref_1.student_id3 is not NULL)))
    left join (select  
          ref_3.xxxxxxxx as c0, 
          ref_7.student_id3 as c1
        from 
          students as ref_2
              left join students3 as ref_3
                right join students3 as ref_4
                on (ref_4.xxxxxxxx ^
-- 962033002
 ref_4.ttt)
              on (ref_3.ttt &&
-- 1194953865
 ref_3.xxxxxxxx)
            inner join students3 as ref_5
              inner join students3 as ref_6
                right join students as ref_7
                on (ref_6.xxxxxxxx >=
-- 624549797
 ref_7.student_id)
              on (ref_6.ttt >=
-- 982936784
 ref_5.ttt)
            on (ref_5.student_id4 is NULL)
        where ref_6.ttt >=
-- 982936784
 ref_4.ttt) as subq_1
    on ((case when null MOD
-- 410409117
 (select ttt from students3)
                 then subq_1.c0 else subq_1.c0 end
             LIKE
-- 1081174232
 subq_1.c0) 
        or (ref_1.student_id3 is NULL))
where subq_1.c0 <
-- 1529195746
 VALUES
-- 1777322269
(
    subq_1.c0)