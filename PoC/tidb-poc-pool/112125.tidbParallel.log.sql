select  
  subq_0.c2 as c0
from 
  (select  
          ref_2.student_id4 as c0, 
          32 as c1, 
          ref_2.student_id4 as c2, 
          (select xxxxxxxx from students3)
             as c3
        from 
          students3 as ref_0
                inner join students3 as ref_1
                on (ref_0.ttt <>
-- 1505188091
 ref_1.ttt)
              right join students3 as ref_2
              on (ref_0.xxxxxxxx >
-- 867769063
 ref_2.xxxxxxxx)
            inner join students3 as ref_3
            on ((ref_3.xxxxxxxx MOD
-- 87562551
 ref_3.student_id4) 
                or (ref_0.xxxxxxxx *
-- 583752421
 ref_0.student_id4))
        where EXISTS (
          select  
              ref_2.student_id4 as c0, 
              ref_3.ttt as c1, 
              ref_3.ttt as c2, 
              ref_0.student_id4 as c3, 
              ref_0.ttt as c4
            from 
              students as ref_4
            where ref_0.xxxxxxxx =
-- 648774058
 null)) as subq_0
    right join (select  
          ref_5.student_id as c0, 
          ref_5.student_id3 as c1, 
          ref_5.student_id as c2
        from 
          students as ref_5
        where ((1=1)) 
          or (ref_5.student_id3 is NULL)) as subq_1
    on (subq_0.c3 |
-- 1948641364
 case when subq_0.c3 LIKE
-- 840791588
 subq_0.c3 then case when (1=1) then (select ttt from students3)
               else (select ttt from students3)
               end
             else case when (1=1) then (select ttt from students3)
               else (select ttt from students3)
               end
             end
          )
where subq_0.c3 >=
-- 1770086200
 VALUES
-- 992105692
(
    subq_0.c3)