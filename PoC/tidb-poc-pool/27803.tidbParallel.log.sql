select  
  subq_1.c0 as c0, 
  round
-- 1752591540
(
    subq_0.c7,
    subq_0.c7) as c1, 
  ref_8.student_id as c2, 
  subq_1.c0 as c3, 
  ref_4.ttt as c4, 
  greatest
-- 1126130520
(
    ref_4.ttt,
    37) as c5, 
  subq_1.c0 as c6
from 
  (select  
            ref_0.student_id3 as c0, 
            ref_1.student_id2 as c1, 
            ref_3.xxxxxxxx as c2, 
            ref_1.student_id3 as c3, 
            ref_1.student_id3 as c4, 
            ref_0.student_id2 as c5, 
            63 as c6, 
            ref_0.student_id3 as c7
          from 
            students as ref_0
                left join students as ref_1
                on (EXISTS (
                    select  
                        ref_0.student_id3 as c0
                      from 
                        students as ref_2
                      where (select xxxxxxxx from students3)
                           &
-- 1144603008
 (select ttt from students3)
                          ))
              inner join students3 as ref_3
              on (ref_3.xxxxxxxx %
-- 1573516788
 ref_3.xxxxxxxx)
          where null >
-- 1618544319
 ref_1.student_id3) as subq_0
      left join students3 as ref_4
      on (subq_0.c3 AND
-- 52397399
 ref_4.ttt)
    inner join (select  
              ref_6.xxxxxxxx as c0
            from 
              students3 as ref_5
                inner join students3 as ref_6
                  left join students as ref_7
                  on (ref_6.xxxxxxxx /
-- 1266021171
 ref_6.ttt)
                on (ref_5.xxxxxxxx = ref_6.xxxxxxxx )
            where ((1<>1)) 
              and (ref_5.student_id4 MOD
-- 320177687
 96)) as subq_1
        left join students as ref_8
        on (subq_1.c0 *
-- 575617312
 ref_8.student_id2)
      inner join (select  
            ref_9.student_id as c0
          from 
            students as ref_9
          where (1=1)) as subq_2
      on (null /
-- 282796385
 ref_8.student_id2)
    on ((VALUES
-- 1882842265
(
            ref_4.ttt) ||
-- 956265350
 (select student_id4 from students3)
            ) 
        or ((ref_4.ttt !=
-- 1057503615
 subq_0.c4) 
          and (ref_4.ttt XOR
-- 2015346099
 ref_4.xxxxxxxx)))
where coalesce((select ttt from students3)
      ,
    ref_4.ttt) AND
-- 1228986977
 ref_4.xxxxxxxx