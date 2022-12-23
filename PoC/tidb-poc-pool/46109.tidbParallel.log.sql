select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2, 
  subq_0.c0 as c3, 
  subq_0.c0 as c4, 
  subq_0.c0 as c5, 
  subq_0.c0 as c6, 
  nullif(subq_0.c0,
    subq_0.c0) as c7, 
  subq_0.c0 as c8, 
  (select ttt from students3)
     as c9, 
  subq_0.c0 as c10, 
  subq_0.c0 as c11, 
  subq_0.c0 as c12, 
  subq_0.c0 as c13, 
  subq_0.c0 as c14, 
  92 as c15, 
  case when subq_0.c0 XOR
-- 22438616
 subq_0.c0 then (select student_id from students)
       else (select student_id from students)
       end
     as c16, 
  subq_0.c0 as c17
from 
  (select  
        ref_2.student_id2 as c0
      from 
        students3 as ref_0
          inner join students as ref_1
              inner join students as ref_2
              on (null >=
-- 959185480
 null)
            right join students3 as ref_3
              inner join students3 as ref_4
                inner join students as ref_5
                on (ref_4.xxxxxxxx /
-- 269227448
 ref_4.ttt)
              on ((ref_3.xxxxxxxx MOD
-- 928130539
 ref_3.ttt) 
                  and (ref_3.xxxxxxxx /
-- 269227448
 null))
            on ((ref_4.ttt ^
-- 1581611011
 ref_2.student_id2) 
                and ((1<>1)))
          on (ref_0.student_id4 = ref_5.student_id )
      where ((1<>1)) 
        or ((ref_0.xxxxxxxx >=
-- 602188113
 ref_3.ttt) 
          or (ref_2.student_id is not NULL))) as subq_0
where (CEILING
-- 658457802
(
      case when subq_0.c0 MOD
-- 498008900
 (select xxxxxxxx from students3)
             then (select xxxxxxxx from students3)
           else (select xxxxxxxx from students3)
           end
        ) >=
-- 1671501905
 case when 36 =
-- 460855525
 (select ttt from students3)
           then null else null end
      ) 
  or (24 >=
-- 1479250269
 SLEEP
-- 681468557
(
      VALUES
-- 908314339
(
        subq_0.c0)))