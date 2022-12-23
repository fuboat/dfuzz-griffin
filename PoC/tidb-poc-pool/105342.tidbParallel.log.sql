select  
  (select xxxxxxxx from students3)
     as c0, 
  ref_9.student_id2 as c1, 
  ref_9.student_id as c2
from 
  (select  
            ref_0.xxxxxxxx as c0, 
            ref_0.student_id4 as c1, 
            ref_0.student_id4 as c2, 
            ref_0.ttt as c3, 
            ref_0.student_id4 as c4, 
            ref_0.student_id4 as c5, 
            (select student_id4 from students3)
               as c6, 
            ref_0.student_id4 as c7
          from 
            students3 as ref_0
          where ref_0.student_id4 !=
-- 1180889079
 ref_0.xxxxxxxx) as subq_0
      inner join (select  
              (select xxxxxxxx from students3)
                 as c0, 
              ref_1.ttt as c1, 
              ref_2.student_id3 as c2, 
              ref_1.ttt as c3, 
              ref_2.student_id2 as c4, 
              ref_2.student_id2 as c5, 
              ref_2.student_id3 as c6, 
              (select student_id4 from students3)
                 as c7, 
              ref_1.ttt as c8, 
              ref_1.ttt as c9, 
              ref_1.xxxxxxxx as c10, 
              ref_2.student_id3 as c11, 
              ref_2.student_id2 as c12, 
              ref_2.student_id as c13, 
              ref_1.xxxxxxxx as c14, 
              ref_1.ttt as c15, 
              ref_2.student_id3 as c16, 
              ref_2.student_id3 as c17
            from 
              students3 as ref_1
                inner join students as ref_2
                on (ref_1.student_id4 >
-- 1799419879
 ref_1.ttt)
            where ((((ref_1.xxxxxxxx %
-- 240094112
 19) 
                    or (ref_1.ttt AND
-- 1555917759
 ref_1.ttt)) 
                  and (ref_1.xxxxxxxx ^
-- 1043376243
 null)) 
                and (ref_2.student_id2 *
-- 1198335280
 ref_1.ttt)) 
              or (ref_1.xxxxxxxx >
-- 459860081
 ref_1.student_id4)) as subq_1
        inner join students3 as ref_3
            right join students as ref_4
            on (ref_3.student_id4 = ref_4.student_id )
          inner join students as ref_5
          on ((ref_4.student_id3 =
-- 1299302580
 ref_3.xxxxxxxx) 
              and (ref_3.ttt ^
-- 232970514
 ref_3.ttt))
        on (subq_1.c6 = ref_5.student_id )
      on (subq_0.c2 = ref_3.student_id4 )
    inner join students3 as ref_6
        inner join students as ref_7
            right join students as ref_8
            on (ref_8.student_id3 is not NULL)
          left join students as ref_9
          on (ref_7.student_id = ref_9.student_id )
        on (ref_6.ttt is NULL)
      left join (select  
            ref_11.student_id as c0, 
            ref_11.student_id3 as c1, 
            ref_12.student_id as c2, 
            ref_10.student_id4 as c3, 
            ref_11.student_id2 as c4, 
            (select student_id from students)
               as c5, 
            ref_12.student_id3 as c6, 
            ref_11.student_id3 as c7, 
            ref_12.student_id2 as c8, 
            ref_11.student_id as c9, 
            53 as c10, 
            ref_10.student_id4 as c11, 
            23 as c12, 
            ref_10.student_id4 as c13, 
            ref_10.student_id4 as c14, 
            ref_10.xxxxxxxx as c15, 
            ref_12.student_id as c16, 
            ref_11.student_id as c17, 
            ref_10.ttt as c18, 
            ref_10.student_id4 as c19
          from 
            students3 as ref_10
                inner join students as ref_11
                on (ref_10.student_id4 !=
-- 1180889079
 ref_10.xxxxxxxx)
              inner join students as ref_12
              on (ref_10.ttt OR
-- 1537387453
 ref_10.xxxxxxxx)
          where (ref_10.ttt /
-- 816664702
 ref_10.ttt) 
            or (ref_10.xxxxxxxx !=
-- 2003086469
 ref_10.ttt)) as subq_2
      on ((1<>1))
    on (subq_1.c17 =
-- 1299302580
 subq_1.c14)
where subq_1.c1 /
-- 1134550627
 VALUES
-- 952011763
(
    ref_3.xxxxxxxx)