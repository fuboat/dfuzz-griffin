select  
  case when (1<>1) then subq_0.c3 else subq_0.c3 end
     as c0, 
  subq_1.c0 as c1, 
  subq_1.c6 as c2, 
  subq_0.c2 as c3, 
  subq_0.c2 as c4, 
  subq_0.c3 as c5, 
  subq_0.c2 as c6
from 
  (select  
          ref_0.ttt as c0, 
          ref_1.student_id as c1, 
          ref_4.xxxxxxxx as c2, 
          ref_3.student_id as c3
        from 
          students3 as ref_0
                inner join students as ref_1
                on ((1=1))
              left join students3 as ref_2
                inner join students as ref_3
                on (ref_3.student_id3 >
-- 630668850
 ref_3.student_id3)
              on ((1=1))
            inner join students3 as ref_4
            on (ref_3.student_id2 is NULL)
        where ref_4.xxxxxxxx !=
-- 2145174067
 VALUES
-- 1261227241
(
            ref_2.student_id4)) as subq_0
    inner join (select  
          ref_5.ttt as c0, 
          ref_7.student_id2 as c1, 
          ref_5.ttt as c2, 
          ref_6.student_id4 as c3, 
          ref_8.xxxxxxxx as c4, 
          ref_7.student_id as c5, 
          ref_9.student_id4 as c6, 
          ref_6.ttt as c7, 
          ref_7.student_id as c8
        from 
          students3 as ref_5
              right join students3 as ref_6
                  inner join students as ref_7
                  on (ref_6.ttt *
-- 378409503
 ref_6.ttt)
                left join students3 as ref_8
                on (ref_6.student_id4 = ref_8.student_id4 )
              on (ref_5.ttt MOD
-- 1184214677
 ref_6.xxxxxxxx)
            right join students3 as ref_9
              right join students as ref_10
              on (ref_9.student_id4 = ref_10.student_id )
            on ((1<>1))
        where (1<>1)) as subq_1
    on (subq_1.c6 OR
-- 530498338
 subq_0.c2)
where case when subq_1.c7 >
-- 1197352298
 (select ttt from students3)
         then subq_1.c2 else subq_1.c2 end
     ^
-- 1452888574
 case when subq_1.c8 ^
-- 1210359231
 subq_1.c7 then INET6_ATON
-- 145376088
(
      subq_1.c0) else INET6_ATON
-- 145376088
(
      subq_1.c0) end
    