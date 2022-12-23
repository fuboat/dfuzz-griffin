select  
  pow
-- 823910783
(
    ref_6.student_id2,
    subq_3.c1) as c0, 
  ref_7.student_id as c1, 
  case when subq_3.c7 OR
-- 1223650303
 ref_6.student_id3 then ref_7.student_id2 else ref_7.student_id2 end
     as c2
from 
  (select  
            ref_1.student_id3 as c0, 
            ref_2.ttt as c1, 
            ref_0.student_id3 as c2, 
            ref_1.student_id3 as c3, 
            ref_2.student_id4 as c4, 
            ref_1.student_id2 as c5, 
            ref_0.student_id3 as c6, 
            ref_1.student_id3 as c7
          from 
            students as ref_0
              right join students as ref_1
                inner join students3 as ref_2
                on (ref_2.ttt *
-- 1475160574
 ref_2.ttt)
              on (ref_2.xxxxxxxx is NULL)
          where EXISTS (
            select  
                87 as c0, 
                ref_0.student_id as c1, 
                61 as c2, 
                66 as c3, 
                ref_1.student_id2 as c4, 
                ref_2.xxxxxxxx as c5, 
                ref_3.student_id3 as c6
              from 
                students as ref_3
              where ref_2.xxxxxxxx LIKE
-- 484036461
 ref_2.ttt)) as subq_0
      right join (select  
              ref_4.student_id3 as c0, 
              ref_4.student_id2 as c1, 
              ref_4.student_id2 as c2, 
              ref_4.student_id3 as c3, 
              ref_4.student_id as c4, 
              ref_4.student_id3 as c5, 
              ref_4.student_id3 as c6
            from 
              students as ref_4
            where ref_4.student_id3 MOD
-- 1741462701
 (select xxxxxxxx from students3)
                ) as subq_1
        inner join students3 as ref_5
              left join students as ref_6
              on ((select xxxxxxxx from students3)
                     is not NULL)
            left join students as ref_7
              inner join students as ref_8
              on ((select xxxxxxxx from students3)
                     *
-- 1849557795
 null)
            on (ref_6.student_id2 = ref_8.student_id )
          left join (select  
                ref_9.ttt as c0, 
                ref_9.ttt as c1, 
                (select student_id2 from students)
                   as c2, 
                ref_9.xxxxxxxx as c3, 
                ref_9.student_id4 as c4
              from 
                students3 as ref_9
              where ref_9.student_id4 >
-- 1597229291
 ref_9.student_id4) as subq_2
          on (ref_8.student_id = subq_2.c2 )
        on (subq_1.c6 is not NULL)
      on (ref_5.ttt is not NULL)
    left join (select  
          ref_11.student_id4 as c0, 
          ref_11.xxxxxxxx as c1, 
          ref_12.student_id3 as c2, 
          ref_11.ttt as c3, 
          ref_11.xxxxxxxx as c4, 
          ref_10.student_id as c5, 
          ref_11.student_id4 as c6, 
          (select ttt from students3)
             as c7, 
          9 as c8, 
          ref_11.xxxxxxxx as c9, 
          ref_10.student_id2 as c10
        from 
          students as ref_10
            left join students3 as ref_11
              inner join students as ref_12
              on (ref_11.student_id4 = ref_12.student_id )
            on (ref_10.student_id2 = ref_12.student_id )
        where ref_11.ttt LIKE
-- 1543891187
 ref_11.ttt) as subq_3
    on (WEEK
-- 1184726823
(
          subq_2.c3,
          subq_3.c7) is NULL)
where VALUES
-- 2084261667
(
    ref_5.ttt) /
-- 1846158627
 subq_3.c7