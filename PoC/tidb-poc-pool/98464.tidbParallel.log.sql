select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2, 
  nullif(subq_0.c0,
    subq_0.c0) as c3
from 
  (select  
        ref_1.student_id3 as c0
      from 
        students3 as ref_0
          inner join students as ref_1
                inner join students3 as ref_2
                on ((ref_2.ttt <
-- 1359512183
 ref_1.student_id) 
                    and ((((ref_2.ttt =
-- 476667372
 ref_2.ttt) 
                          or (ref_2.ttt >=
-- 1137949908
 ref_2.xxxxxxxx)) 
                        and (ref_2.xxxxxxxx |
-- 937558955
 ref_2.student_id4)) 
                      and (ref_2.xxxxxxxx MOD
-- 564325578
 ref_1.student_id2)))
              inner join students3 as ref_3
              on ((1<>1))
            left join students as ref_4
              left join students3 as ref_5
              on ((ref_5.ttt is not NULL) 
                  or ((1=1)))
            on (ref_2.ttt |
-- 1859031536
 ref_3.student_id4)
          on (ref_0.xxxxxxxx = ref_3.xxxxxxxx )
      where (1=1)) as subq_0
where case when null >=
-- 1750003033
 coalesce(null,
        null) then case when coalesce(null,
          LENGTH
-- 189258051
(
            subq_0.c0)) ^
-- 1894519218
 VALUES
-- 1777322269
(
          subq_0.c0) then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
       else case when coalesce(null,
          LENGTH
-- 189258051
(
            subq_0.c0)) ^
-- 1894519218
 VALUES
-- 1777322269
(
          subq_0.c0) then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
       end
     XOR
-- 1336092622
 null