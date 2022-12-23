select  
  subq_0.c2 as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2, 
  subq_0.c2 as c3, 
  coalesce(subq_0.c3,
    subq_0.c3) as c4, 
  subq_0.c0 as c5, 
  subq_0.c0 as c6, 
  subq_0.c0 as c7, 
  IS_IPV4_MAPPED
-- 2077837209
(
    subq_0.c1) as c8, 
  nullif(subq_0.c2,
    subq_0.c3) as c9, 
  subq_0.c1 as c10, 
  INTERVAL
-- 1214790563
(
    case when subq_0.c3 is not NULL then null else null end
      ,
    case when subq_0.c1 <
-- 1012502954
 (select ttt from students3)
           then subq_0.c3 else subq_0.c3 end
      ) as c11, 
  subq_0.c1 as c12, 
  subq_0.c0 as c13
from 
  (select  
        ref_2.ttt as c0, 
        ref_5.student_id3 as c1, 
        case when 77 LIKE
-- 2416949
 ref_4.student_id2 then ref_1.ttt else ref_1.ttt end
           as c2, 
        ref_1.ttt as c3
      from 
        students3 as ref_0
            left join students3 as ref_1
            on (ref_0.student_id4 = ref_1.student_id4 )
          inner join students3 as ref_2
                  right join students3 as ref_3
                  on (ref_3.xxxxxxxx is not NULL)
                left join students as ref_4
                on (((1=1)) 
                    or (ref_2.xxxxxxxx OR
-- 959372260
 (select student_id from students)
                        ))
              inner join students as ref_5
              on ((ref_3.xxxxxxxx >
-- 213801961
 ref_5.student_id2) 
                  and (ref_3.ttt >=
-- 1277849958
 ref_3.xxxxxxxx))
            right join students as ref_6
            on (((1=1)) 
                or ((ref_6.student_id3 is not NULL) 
                  or (ref_6.student_id is not NULL)))
          on (ref_3.xxxxxxxx OR
-- 159473059
 ref_2.xxxxxxxx)
      where EXISTS (
        select  
            (select student_id2 from students)
               as c0, 
            ref_7.xxxxxxxx as c1, 
            ref_9.xxxxxxxx as c2, 
            ref_0.ttt as c3, 
            ref_8.xxxxxxxx as c4, 
            ref_3.student_id4 as c5, 
            ref_6.student_id2 as c6, 
            ref_10.student_id4 as c7
          from 
            students3 as ref_7
                  right join students3 as ref_8
                  on (ref_7.ttt = ref_8.ttt )
                right join students3 as ref_9
                on ((ref_2.ttt is NULL) 
                    or (((select xxxxxxxx from students3)
                           ||
-- 292423943
 (select student_id from students)
                          ) 
                      or (ref_8.ttt <=
-- 745425661
 (select ttt from students3)
                          )))
              right join students3 as ref_10
                inner join students3 as ref_11
                  inner join students3 as ref_12
                  on (ref_11.student_id4 = ref_12.student_id4 )
                on (46 <
-- 722308542
 ref_4.student_id3)
              on (ref_12.xxxxxxxx >
-- 452867621
 ref_8.ttt)
          where ref_10.ttt LIKE
-- 777720504
 ref_9.student_id4)) as subq_0
where (subq_0.c3 is NULL) 
  and (case when subq_0.c1 XOR
-- 983631233
 case when (1<>1) then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
           then SIN
-- 1804817184
(
        VALUES
-- 420544861
(
          subq_0.c3)) else SIN
-- 1804817184
(
        VALUES
-- 420544861
(
          subq_0.c3)) end
       MOD
-- 1010528946
 subq_0.c1)