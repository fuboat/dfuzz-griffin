select  
  case when (((select ttt from students3)
             >=
-- 737874330
 TIMESTAMP
-- 97859745
(
            subq_0.c0,
            (select ttt from students3)
              )) 
        and ((1=1))) 
      or ((right
-- 888015460
(
            null,
            (select ttt from students3)
              ) &&
-- 970339393
 (select xxxxxxxx from students3)
            ) 
        and (subq_0.c1 XOR
-- 2038453666
 (select ttt from students3)
            )) then subq_0.c2 else subq_0.c2 end
     as c0, 
  subq_0.c1 as c1, 
  coalesce(subq_0.c0,
    subq_0.c2) as c2, 
  6 as c3, 
  subq_0.c1 as c4, 
  subq_0.c2 as c5, 
  subq_0.c2 as c6, 
  subq_0.c1 as c7, 
  subq_0.c2 as c8, 
  subq_0.c0 as c9, 
  78 as c10, 
  subq_0.c0 as c11, 
  nullif(subq_0.c1,
    subq_0.c2) as c12, 
  case when ((1=1)) 
      or (((select xxxxxxxx from students3)
             |
-- 1056677006
 (select ttt from students3)
            ) 
        and (null <>
-- 443916314
 (select student_id4 from students3)
            )) then subq_0.c1 else subq_0.c1 end
     as c13
from 
  (select  
        ref_6.student_id2 as c0, 
        ref_4.student_id4 as c1, 
        ref_5.student_id3 as c2
      from 
        students3 as ref_0
                right join students as ref_1
                on ((select ttt from students3)
                       <=
-- 838293456
 null)
              inner join students3 as ref_2
                inner join students as ref_3
                  left join students3 as ref_4
                  on (((1=1)) 
                      and ((1<>1)))
                on (ref_4.ttt is not NULL)
              on (ref_2.ttt OR
-- 1960840507
 ref_0.ttt)
            inner join students as ref_5
            on (ref_0.ttt >
-- 1770086200
 ref_4.student_id4)
          left join students as ref_6
            left join students3 as ref_7
            on (ref_6.student_id ^
-- 23698779
 ref_6.student_id2)
          on (ref_7.xxxxxxxx XOR
-- 1872648354
 ref_4.xxxxxxxx)
      where ref_4.xxxxxxxx /
-- 172192384
 1) as subq_0
where ((subq_0.c0 is not NULL) 
    and ((1<>1))) 
  or (coalesce(case when TIMESTAMP
-- 52849201
(
            null,
            subq_0.c1) <
-- 578884665
 null then null else null end
        ,
      VALUES
-- 1365626302
(
        subq_0.c2)) AND
-- 536432691
 null)