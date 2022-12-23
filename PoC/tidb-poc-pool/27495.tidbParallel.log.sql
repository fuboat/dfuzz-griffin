select  
  ref_0.student_id4 as c0, 
  ref_8.xxxxxxxx as c1, 
  ref_0.student_id4 as c2, 
  ref_6.xxxxxxxx as c3
from 
  students3 as ref_0
          right join students as ref_1
          on (ref_1.student_id3 %
-- 498900178
 ref_0.xxxxxxxx)
        inner join students3 as ref_2
        on (ref_2.xxxxxxxx is not NULL)
      left join students as ref_3
          left join students3 as ref_4
                right join students3 as ref_5
                  inner join students3 as ref_6
                  on (ref_6.student_id4 <=
-- 73333996
 ref_5.student_id4)
                on (ref_5.ttt >=
-- 835787884
 ref_5.xxxxxxxx)
              right join students3 as ref_7
              on (ref_5.student_id4 = ref_7.student_id4 )
            left join students3 as ref_8
            on (ref_7.xxxxxxxx = ref_8.xxxxxxxx )
          on (ref_5.ttt <
-- 556202568
 ref_6.student_id4)
        right join (select  
              ref_10.student_id4 as c0, 
              (select ttt from students3)
                 as c1, 
              ref_10.student_id4 as c2, 
              ref_10.xxxxxxxx as c3
            from 
              students as ref_9
                left join students3 as ref_10
                on (ref_9.student_id is NULL)
            where ref_10.ttt XOR
-- 1456764098
 ref_9.student_id2) as subq_0
        on ((ref_4.xxxxxxxx <>
-- 687579920
 ref_4.student_id4) 
            and (ref_6.xxxxxxxx <
-- 880210192
 ref_8.ttt))
      on (case when null LIKE
-- 1119129706
 ref_4.xxxxxxxx then 73 else 73 end
             is not NULL)
    inner join (select  
            ref_11.student_id2 as c0, 
            ref_11.student_id2 as c1, 
            ref_11.student_id3 as c2, 
            ref_11.student_id3 as c3, 
            ref_11.student_id3 as c4, 
            ref_11.student_id as c5, 
            ref_11.student_id3 as c6, 
            ref_11.student_id2 as c7
          from 
            students as ref_11
          where ref_11.student_id3 is not NULL) as subq_1
      left join (select  
            ref_13.student_id as c0, 
            ref_12.student_id2 as c1, 
            ref_13.student_id3 as c2, 
            ref_13.student_id3 as c3, 
            ref_12.student_id2 as c4, 
            ref_13.student_id3 as c5, 
            ref_13.student_id3 as c6
          from 
            students as ref_12
              left join students as ref_13
              on (null AND
-- 557867750
 (select ttt from students3)
                    )
          where ref_12.student_id2 !=
-- 1221098605
 (select xxxxxxxx from students3)
              ) as subq_2
      on (nullif(null,
            null) <>
-- 146988668
 null)
    on ((select ttt from students3)
           is NULL)
where (ref_6.ttt <>
-- 431212037
 VALUES
-- 86354754
(
      ref_4.student_id4)) 
  or ((ref_2.ttt <
-- 1780391104
 ref_8.ttt) 
    and (ref_2.xxxxxxxx is not NULL))