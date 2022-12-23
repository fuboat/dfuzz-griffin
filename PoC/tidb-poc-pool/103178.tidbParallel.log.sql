select  
  53 as c0, 
  subq_1.c0 as c1, 
  coalesce(subq_0.c0,
    subq_0.c0) as c2, 
  subq_0.c3 as c3, 
  case when (65 is NULL) 
      and (((select student_id from students)
             <>
-- 437116466
 subq_1.c4) 
        or (subq_1.c10 &&
-- 1687926652
 subq_1.c9)) then case when (subq_0.c0 is not NULL) 
        and ((subq_1.c5 MOD
-- 1780172261
 subq_1.c10) 
          and (subq_1.c3 MOD
-- 1411328205
 subq_0.c0)) then subq_0.c2 else subq_0.c2 end
       else case when (subq_0.c0 is not NULL) 
        and ((subq_1.c5 MOD
-- 1780172261
 subq_1.c10) 
          and (subq_1.c3 MOD
-- 1411328205
 subq_0.c0)) then subq_0.c2 else subq_0.c2 end
       end
     as c4
from 
  (select  
          ref_2.xxxxxxxx as c0, 
          ref_2.xxxxxxxx as c1, 
          ref_0.student_id2 as c2, 
          ref_1.student_id3 as c3
        from 
          students as ref_0
            right join students as ref_1
                inner join students3 as ref_2
                on (ref_1.student_id = ref_2.student_id4 )
              inner join students as ref_3
                inner join students3 as ref_4
                on (ref_4.student_id4 <>
-- 1237379107
 ref_4.xxxxxxxx)
              on ((select student_id4 from students3)
                     !=
-- 35005211
 ref_2.xxxxxxxx)
            on (ref_0.student_id = ref_1.student_id )
        where EXISTS (
          select  
              ref_6.student_id3 as c0, 
              ref_8.student_id2 as c1, 
              ref_2.student_id4 as c2, 
              ref_1.student_id2 as c3
            from 
              students3 as ref_5
                  inner join students as ref_6
                  on ((1=1))
                inner join students3 as ref_7
                  left join students as ref_8
                  on (ref_7.xxxxxxxx <
-- 1789376348
 null)
                on ((1=1))
            where ref_4.xxxxxxxx %
-- 805750846
 ref_5.xxxxxxxx)) as subq_0
    right join (select  
          BINARY
-- 113974112
(
            ref_10.student_id3) as c0, 
          ref_10.student_id3 as c1, 
          ref_10.student_id as c2, 
          ref_10.student_id2 as c3, 
          ref_9.ttt as c4, 
          ref_9.ttt as c5, 
          ref_11.student_id4 as c6, 
          REPEAT
-- 1328674418
(
            ref_11.xxxxxxxx,
            ref_9.xxxxxxxx) as c7, 
          ref_9.student_id4 as c8, 
          4 as c9, 
          ref_11.ttt as c10
        from 
          students3 as ref_9
              right join students as ref_10
              on (ref_10.student_id MOD
-- 2016764524
 (select student_id4 from students3)
                    )
            right join students3 as ref_11
            on (ref_11.xxxxxxxx XOR
-- 1675518157
 ref_9.ttt)
        where (ref_11.xxxxxxxx XOR
-- 1204275569
 ref_11.xxxxxxxx) 
          and (EXISTS (
            select  
                ref_10.student_id2 as c0, 
                ref_10.student_id2 as c1, 
                ref_11.ttt as c2
              from 
                students as ref_12
              where ref_9.ttt is NULL))) as subq_1
    on (subq_0.c3 = subq_1.c1 )
where case when VALUES
-- 1261227241
(
        subq_0.c1) LIKE
-- 1407392292
 case when ((select xxxxxxxx from students3)
               OR
-- 530498338
 subq_1.c5) 
          and ((subq_0.c1 MOD
-- 1665204916
 subq_1.c8) 
            or (subq_0.c2 =
-- 1756915667
 subq_1.c4)) then subq_1.c0 else subq_1.c0 end
         then subq_0.c0 else subq_0.c0 end
     <=
-- 1431419379
 subq_1.c10