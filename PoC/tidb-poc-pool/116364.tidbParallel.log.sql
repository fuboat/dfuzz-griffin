select  
  subq_1.c0 as c0, 
  subq_1.c0 as c1, 
  MAKEDATE
-- 627317601
(
    case when ((1<>1)) 
        and ((select xxxxxxxx from students3)
             >
-- 1415590277
 subq_0.c0) then null else null end
      ,
    subq_1.c0) as c2
from 
  (select  
          ref_1.ttt as c0
        from 
          students3 as ref_0
              inner join students3 as ref_1
                right join students as ref_2
                on (ref_1.ttt <
-- 1012395799
 ref_1.xxxxxxxx)
              on ((ref_0.student_id4 is NULL) 
                  and ((1<>1)))
            inner join students3 as ref_3
            on (((((1=1)) 
                    or ((ref_2.student_id3 <=
-- 1079835108
 ref_3.ttt) 
                      or ((1<>1)))) 
                  or (ref_0.ttt OR
-- 2088191858
 ref_0.xxxxxxxx)) 
                or ((1=1)))
        where ((ref_1.student_id4 %
-- 698837384
 ref_2.student_id) 
            or (ref_0.xxxxxxxx <=
-- 1617685720
 ref_1.xxxxxxxx)) 
          or ((ref_1.xxxxxxxx is not NULL) 
            or (ref_3.xxxxxxxx is not NULL))) as subq_0
    right join (select  
          ref_4.student_id as c0
        from 
          students as ref_4
        where case when null =
-- 2094475427
 ref_4.student_id2 then null else null end
             >=
-- 1929011482
 (select ttt from students3)
            ) as subq_1
    on ((case when subq_1.c0 ||
-- 981559476
 subq_0.c0 then (select student_id from students)
               else (select student_id from students)
               end
             is not NULL) 
        or (null %
-- 764636968
 subq_1.c0))
where (IS_IPV4_MAPPED
-- 1983126991
(
      subq_0.c0) *
-- 915136302
 VALUES
-- 716374742
(
      subq_1.c0)) 
  or (subq_0.c0 XOR
-- 1234806168
 subq_1.c0)