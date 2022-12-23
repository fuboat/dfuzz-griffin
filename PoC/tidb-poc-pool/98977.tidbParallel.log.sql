select  
  ref_1.student_id3 as c0, 
  ref_1.student_id as c1
from 
  students as ref_0
              right join students as ref_1
              on (ref_0.student_id3 = ref_1.student_id )
            right join students3 as ref_2
                inner join students as ref_3
                on (ref_2.ttt AND
-- 1053031425
 ref_2.ttt)
              right join students as ref_4
              on (ref_3.student_id2 is NULL)
            on (ref_0.student_id3 !=
-- 643434610
 ref_2.ttt)
          inner join students as ref_5
          on (ref_2.ttt ||
-- 496357227
 (select ttt from students3)
                )
        inner join students3 as ref_6
            left join students3 as ref_7
            on (ref_6.student_id4 is not NULL)
          inner join students as ref_8
              left join students3 as ref_9
              on (ref_9.ttt OR
-- 530664456
 ref_8.student_id3)
            inner join students3 as ref_10
              left join students3 as ref_11
                inner join students as ref_12
                on (ref_11.student_id4 = ref_12.student_id )
              on (ref_11.student_id4 <=
-- 404319061
 ref_10.xxxxxxxx)
            on (ref_9.xxxxxxxx = ref_11.xxxxxxxx )
          on (ref_11.xxxxxxxx <=
-- 1566589325
 ref_8.student_id2)
        on (null !=
-- 1549955102
 ref_6.xxxxxxxx)
      inner join (select  
            ref_13.student_id4 as c0, 
            ref_13.ttt as c1, 
            ref_13.xxxxxxxx as c2, 
            ref_13.student_id4 as c3, 
            ref_13.ttt as c4, 
            (select student_id4 from students3)
               as c5, 
            ref_13.ttt as c6, 
            ref_13.student_id4 as c7, 
            ref_13.ttt as c8, 
            ref_13.ttt as c9, 
            ref_13.student_id4 as c10
          from 
            students3 as ref_13
          where ref_13.xxxxxxxx &
-- 1929443410
 ref_13.ttt) as subq_0
      on (ref_1.student_id3 = subq_0.c0 )
    right join (select  
            78 as c0, 
            ref_14.xxxxxxxx as c1, 
            ref_14.xxxxxxxx as c2, 
            ref_14.student_id4 as c3, 
            ref_15.student_id2 as c4
          from 
            students3 as ref_14
              inner join students as ref_15
              on (ref_14.student_id4 = ref_15.student_id )
          where ref_14.ttt OR
-- 136069949
 ref_14.xxxxxxxx) as subq_1
      left join (select  
            ref_16.student_id3 as c0, 
            ref_16.student_id2 as c1, 
            ref_17.student_id4 as c2
          from 
            students as ref_16
                inner join students3 as ref_17
                on (ref_16.student_id2 = ref_17.student_id4 )
              inner join students as ref_18
              on ((1=1))
          where EXISTS (
            select  
                19 as c0, 
                ref_16.student_id2 as c1, 
                ref_18.student_id3 as c2, 
                ref_16.student_id2 as c3
              from 
                students3 as ref_19
              where (select ttt from students3)
                   /
-- 2083516567
 ref_16.student_id3)) as subq_2
      on (subq_1.c4 >=
-- 48736992
 (select ttt from students3)
            )
    on (ref_10.student_id4 = subq_1.c0 )
where (JSON_QUOTE
-- 1754840560
(
      case when 73 LIKE
-- 892240124
 subq_2.c1 then ref_7.xxxxxxxx else ref_7.xxxxxxxx end
        ) is NULL) 
  or ((subq_2.c1 LIKE
-- 892240124
 case when subq_1.c1 <>
-- 1100976156
 subq_1.c2 then ref_8.student_id else ref_8.student_id end
        ) 
    or ((select student_id from students)
         !=
-- 643434610
 subq_0.c6))