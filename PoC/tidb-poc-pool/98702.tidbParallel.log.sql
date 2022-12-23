select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  subq_0.c1 as c2, 
  subq_0.c1 as c3, 
  subq_0.c1 as c4
from 
  (select  
        ref_6.student_id as c0, 
        ref_1.ttt as c1
      from 
        students3 as ref_0
                  left join students3 as ref_1
                  on ((ref_0.ttt is not NULL) 
                      and (ref_0.ttt <
-- 706043324
 ref_0.ttt))
                inner join students as ref_2
                on ((1<>1))
              inner join students3 as ref_3
              on (ref_1.student_id4 = ref_3.student_id4 )
            inner join students3 as ref_4
              left join students as ref_5
                left join students as ref_6
                on ((1<>1))
              on (ref_4.ttt |
-- 1338299904
 ref_4.xxxxxxxx)
            on ((select ttt from students3)
                   ||
-- 1124311574
 ref_0.xxxxxxxx)
          right join students3 as ref_7
          on (ref_7.ttt <>
-- 1850952926
 ref_4.xxxxxxxx)
      where (ref_5.student_id2 /
-- 2103318776
 ref_4.xxxxxxxx) 
        or (ref_0.xxxxxxxx /
-- 1432114613
 ref_7.ttt)) as subq_0
where INET6_ATON
-- 855320512
(
    case when ((select xxxxxxxx from students3)
             <>
-- 1065103348
 subq_0.c1) 
        and (VALUES
-- 332682669
(
            subq_0.c0) OR
-- 530498338
 subq_0.c1) then subq_0.c1 else subq_0.c1 end
      ) *
-- 350322227
 case when null XOR
-- 553160358
 subq_0.c0 then null else null end
    