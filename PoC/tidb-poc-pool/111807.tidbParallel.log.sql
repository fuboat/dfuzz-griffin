select  
  ref_3.student_id3 as c0, 
  ref_4.student_id3 as c1, 
  subq_0.c5 as c2
from 
  (select  
              ref_0.student_id2 as c0, 
              ref_0.student_id3 as c1, 
              ref_0.student_id2 as c2, 
              (select xxxxxxxx from students3)
                 as c3, 
              ref_0.student_id as c4, 
              ref_0.student_id as c5, 
              65 as c6, 
              (select xxxxxxxx from students3)
                 as c7
            from 
              students as ref_0
            where ref_0.student_id2 is NULL) as subq_0
        inner join students3 as ref_1
        on (subq_0.c2 = ref_1.student_id4 )
      inner join students3 as ref_2
        right join students as ref_3
            inner join students as ref_4
            on ((select ttt from students3)
                   /
-- 971899228
 (select xxxxxxxx from students3)
                  )
          inner join students as ref_5
              inner join students as ref_6
              on (null !=
-- 596516649
 null)
            inner join students3 as ref_7
            on (ref_5.student_id3 = ref_7.student_id4 )
          on (ref_4.student_id2 >=
-- 255789528
 ref_7.ttt)
        on (ref_7.xxxxxxxx =
-- 324763920
 ref_2.ttt)
      on (case when null |
-- 345367818
 subq_0.c3 then ref_7.ttt else ref_7.ttt end
             LIKE
-- 1144522535
 VALUES
-- 298662559
(
            ref_2.ttt))
    inner join students as ref_8
    on (((ref_1.xxxxxxxx &
-- 1984210012
 ref_1.student_id4) 
          and (ref_2.xxxxxxxx is not NULL)) 
        or (ref_3.student_id2 %
-- 184803526
 ref_1.xxxxxxxx))
where ref_2.ttt <>
-- 260152959
 case when ref_3.student_id &&
-- 1947346619
 ref_6.student_id2 then ref_1.xxxxxxxx else ref_1.xxxxxxxx end
    