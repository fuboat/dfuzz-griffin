select  
  subq_0.c0 as c0
from 
  (select  
            ref_1.xxxxxxxx as c0, 
            ref_1.student_id4 as c1, 
            ref_1.student_id4 as c2, 
            ref_1.ttt as c3, 
            ref_1.xxxxxxxx as c4, 
            ref_0.student_id4 as c5, 
            ref_0.xxxxxxxx as c6, 
            ref_0.xxxxxxxx as c7, 
            ref_0.student_id4 as c8, 
            28 as c9, 
            (select student_id4 from students3)
               as c10, 
            ref_1.ttt as c11
          from 
            students3 as ref_0
              inner join students3 as ref_1
              on ((ref_1.student_id4 &
-- 1431628572
 (select student_id4 from students3)
                      ) 
                  and (ref_1.xxxxxxxx /
-- 211871107
 ref_1.student_id4))
          where ((((select ttt from students3)
                     XOR
-- 736067389
 ref_1.ttt) 
                and (ref_0.ttt is not NULL)) 
              and ((select student_id4 from students3)
                   LIKE
-- 604109392
 ref_0.student_id4)) 
            and (ref_0.xxxxxxxx MOD
-- 1353162969
 ref_0.ttt)) as subq_0
      right join students3 as ref_2
          left join students3 as ref_3
          on (ref_2.ttt |
-- 915024440
 ref_3.ttt)
        inner join (select  
                ref_5.xxxxxxxx as c0, 
                ref_4.xxxxxxxx as c1, 
                (select student_id3 from students)
                   as c2, 
                (select student_id3 from students)
                   as c3, 
                ref_4.ttt as c4
              from 
                students3 as ref_4
                  inner join students3 as ref_5
                  on (ref_4.xxxxxxxx = ref_5.xxxxxxxx )
              where ref_4.xxxxxxxx OR
-- 1185030710
 ref_4.ttt) as subq_1
          inner join students3 as ref_6
          on (subq_1.c4 &
-- 963771287
 62)
        on (null AND
-- 1774915278
 subq_1.c4)
      on (subq_0.c1 /
-- 2069664446
 subq_1.c1)
    left join (select  
          ref_11.student_id3 as c0, 
          case when ref_10.student_id ^
-- 916900482
 ref_12.xxxxxxxx then ref_10.student_id3 else ref_10.student_id3 end
             as c1, 
          ref_12.student_id4 as c2
        from 
          students3 as ref_7
                inner join students3 as ref_8
                on (ref_7.ttt = ref_8.ttt )
              right join students as ref_9
              on (((select student_id4 from students3)
                       is NULL) 
                  and ((1=1)))
            inner join students as ref_10
                inner join students as ref_11
                on (((1<>1)) 
                    and ((1=1)))
              right join students3 as ref_12
              on ((((ref_12.xxxxxxxx !=
-- 1787063274
 ref_12.ttt) 
                      and (ref_12.xxxxxxxx /
-- 77768181
 ref_12.xxxxxxxx)) 
                    and (ref_12.xxxxxxxx AND
-- 734942923
 ref_12.xxxxxxxx)) 
                  and (ref_12.ttt ||
-- 1312496221
 ref_12.xxxxxxxx))
            on (ref_11.student_id3 %
-- 1189534728
 ref_12.xxxxxxxx)
        where EXISTS (
          select  
              ref_9.student_id3 as c0, 
              ref_11.student_id3 as c1, 
              ref_11.student_id3 as c2, 
              ref_11.student_id3 as c3, 
              ref_10.student_id as c4, 
              ref_8.student_id4 as c5
            from 
              students as ref_13
            where (ref_10.student_id3 <>
-- 2067326126
 ref_8.ttt) 
              or ((((select ttt from students3)
                       is not NULL) 
                  and ((1<>1))) 
                and (ref_12.ttt <=
-- 1642158685
 ref_7.ttt)))) as subq_2
    on (subq_1.c0 ||
-- 917821083
 subq_0.c1)
where (VALUES
-- 1236614249
(
      subq_0.c0) <=
-- 1790993496
 ref_2.ttt) 
  or (subq_0.c6 MOD
-- 1353093462
 subq_0.c1)