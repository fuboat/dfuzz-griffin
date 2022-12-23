select  
  atan
-- 502341798
(
    case when ref_5.student_id4 is NULL then ref_3.xxxxxxxx else ref_3.xxxxxxxx end
      ,
    LOG
-- 1526226967
(
      subq_1.c0,
      (select ttt from students3)
        )) as c0, 
  ref_2.student_id3 as c1, 
  ref_3.xxxxxxxx as c2, 
  subq_0.c1 as c3
from 
  (select  
              ref_0.student_id4 as c0, 
              ref_0.ttt as c1, 
              ref_0.student_id4 as c2, 
              ref_0.xxxxxxxx as c3, 
              ref_0.ttt as c4, 
              ref_0.ttt as c5
            from 
              students3 as ref_0
            where (1=1)) as subq_0
        left join students as ref_1
          right join students as ref_2
            inner join students3 as ref_3
                inner join students3 as ref_4
                on (ref_3.student_id4 = ref_4.student_id4 )
              inner join students3 as ref_5
                inner join students as ref_6
                on (ref_5.xxxxxxxx *
-- 1991516270
 ref_6.student_id)
              on (ref_6.student_id2 LIKE
-- 1646400734
 ref_5.ttt)
            on (ref_2.student_id3 = ref_3.student_id4 )
          on (ref_5.xxxxxxxx OR
-- 1081038894
 ref_5.ttt)
        on ((1<>1))
      left join (select  
            ref_7.ttt as c0, 
            ref_7.student_id4 as c1, 
            (select student_id from students)
               as c2
          from 
            students3 as ref_7
          where (ref_7.student_id4 |
-- 790104068
 ref_7.ttt) 
            and ((1=1))) as subq_1
      on (ref_1.student_id2 is not NULL)
    inner join students3 as ref_8
    on (ref_4.student_id4 %
-- 2036359196
 ref_5.xxxxxxxx)
where ref_8.ttt |
-- 799009241
 VALUES
-- 1774706704
(
    ref_5.xxxxxxxx)