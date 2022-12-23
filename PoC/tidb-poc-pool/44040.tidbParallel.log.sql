select  
  ref_3.xxxxxxxx as c0
from 
  (select  
          ref_0.ttt as c0, 
          ref_0.ttt as c1
        from 
          students3 as ref_0
        where ((1=1)) 
          or (1 is not NULL)) as subq_0
    right join (select  
              ref_1.xxxxxxxx as c0, 
              ref_1.ttt as c1, 
              88 as c2
            from 
              students3 as ref_1
            where (ref_1.xxxxxxxx /
-- 1197882164
 ref_1.student_id4) 
              and ((1<>1))) as subq_1
        inner join students as ref_2
          inner join students3 as ref_3
            right join students3 as ref_4
            on (ref_3.student_id4 &&
-- 400889327
 ref_4.xxxxxxxx)
          on (ref_4.student_id4 OR
-- 998256876
 (select xxxxxxxx from students3)
                )
        on (subq_1.c1 is not NULL)
      right join students as ref_5
        left join students3 as ref_6
          right join students as ref_7
          on (ref_7.student_id &&
-- 400889327
 (select xxxxxxxx from students3)
                )
        on (ref_5.student_id3 OR
-- 1537387453
 ref_6.ttt)
      on (ref_7.student_id2 >=
-- 1083651148
 91)
    on (subq_0.c0 XOR
-- 496424175
 subq_0.c0)
where case when subq_0.c1 >
-- 393352512
 subq_1.c0 then case when ref_6.xxxxxxxx ^
-- 998597238
 subq_1.c0 then ref_5.student_id3 else ref_5.student_id3 end
       else case when ref_6.xxxxxxxx ^
-- 998597238
 subq_1.c0 then ref_5.student_id3 else ref_5.student_id3 end
       end
     XOR
-- 433142383
 VALUES
-- 543105141
(
    ref_4.ttt)