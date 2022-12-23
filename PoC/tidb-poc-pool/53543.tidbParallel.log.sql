select  
  ref_0.student_id as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2, 
  case when null &&
-- 939183393
 ref_1.xxxxxxxx then ref_2.ttt else ref_2.ttt end
     as c3, 
  ref_1.student_id4 as c4, 
  ref_1.student_id4 as c5
from 
  students as ref_0
    left join students3 as ref_1
        left join students3 as ref_2
        on ((ref_1.xxxxxxxx =
-- 1724694082
 ref_1.xxxxxxxx) 
            or (((1<>1)) 
              and ((1=1))))
      left join (select  
            ref_3.student_id3 as c0
          from 
            students as ref_3
          where (null =
-- 336351825
 (select ttt from students3)
                ) 
            and (null !=
-- 1098526873
 (select xxxxxxxx from students3)
                )) as subq_0
      on ((ref_2.xxxxxxxx <
-- 501797827
 ref_2.student_id4) 
          or (ref_1.ttt ^
-- 344323580
 ref_2.student_id4))
    on (ref_2.ttt >=
-- 1555917759
 ref_2.xxxxxxxx)
where ref_1.ttt %
-- 240094112
 VALUES
-- 1746943939
(
    ref_2.ttt)