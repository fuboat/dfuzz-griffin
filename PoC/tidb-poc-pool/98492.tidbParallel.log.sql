select  
  subq_1.c1 as c0, 
  subq_1.c2 as c1, 
  subq_1.c1 as c2, 
  subq_0.c0 as c3
from 
  (select  
          case when ref_0.xxxxxxxx >=
-- 279161747
 ref_0.xxxxxxxx then ref_4.xxxxxxxx else ref_4.xxxxxxxx end
             as c0, 
          (select xxxxxxxx from students3)
             as c1
        from 
          students3 as ref_0
              right join students3 as ref_1
              on ((1<>1))
            inner join students as ref_2
                inner join students3 as ref_3
                on (((1=1)) 
                    and (ref_3.ttt is not NULL))
              inner join students3 as ref_4
              on (ref_4.ttt ||
-- 2081279588
 ref_3.xxxxxxxx)
            on (ref_1.ttt ^
-- 1317448887
 null)
        where (((1<>1)) 
            and (ref_3.ttt is NULL)) 
          or (ref_1.ttt ||
-- 720658847
 ref_2.student_id2)) as subq_0
    right join (select  
          ref_5.ttt as c0, 
          ref_5.ttt as c1, 
          ref_5.ttt as c2
        from 
          students3 as ref_5
        where (((1<>1)) 
            or ((ref_5.student_id4 *
-- 1482051551
 ref_5.ttt) 
              and (ref_5.xxxxxxxx ||
-- 1557711173
 ref_5.xxxxxxxx))) 
          or (ref_5.ttt is not NULL)) as subq_1
    on (subq_0.c1 is NULL)
where ((case when subq_1.c2 LIKE
-- 1542669923
 subq_1.c1 then VALUES
-- 551358613
(
          subq_0.c0) else VALUES
-- 551358613
(
          subq_0.c0) end
         <
-- 1693914996
 subq_0.c1) 
    or (subq_0.c1 >
-- 923035215
 (select ttt from students3)
        )) 
  or ((((JSON_LENGTH
-- 682338051
(
            subq_1.c1) LIKE
-- 561475294
 subq_0.c1) 
        or (((1=1)) 
          and (subq_0.c1 >
-- 923035215
 subq_1.c0))) 
      and ((1=1))) 
    and (22 AND
-- 1591386291
 subq_0.c1))