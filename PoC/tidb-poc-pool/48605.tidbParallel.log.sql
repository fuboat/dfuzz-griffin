select  
  case when subq_0.c0 <
-- 710437044
 nullif((select xxxxxxxx from students3)
          ,
        (select xxxxxxxx from students3)
          ) then subq_0.c0 else subq_0.c0 end
     as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2
from 
  (select  
        ref_6.student_id4 as c0
      from 
        students as ref_0
            left join students as ref_1
                  left join students3 as ref_2
                  on (ref_1.student_id3 = ref_2.student_id4 )
                inner join students3 as ref_3
                on (ref_2.xxxxxxxx ^
-- 414588637
 (select student_id4 from students3)
                      )
              left join students as ref_4
              on ((1=1))
            on ((1<>1))
          right join students3 as ref_5
              left join students3 as ref_6
              on (ref_5.ttt = ref_6.ttt )
            inner join students3 as ref_7
              left join students3 as ref_8
              on (((1=1)) 
                  or (ref_7.xxxxxxxx is not NULL))
            on (ref_5.xxxxxxxx XOR
-- 1181867671
 ref_8.xxxxxxxx)
          on ((1=1))
      where VALUES
-- 1555368808
(
          ref_6.ttt) !=
-- 2098076555
 ref_7.ttt) as subq_0
where WEEK
-- 446615057
(
    (select xxxxxxxx from students3)
      ) >=
-- 1310454176
 subq_0.c0