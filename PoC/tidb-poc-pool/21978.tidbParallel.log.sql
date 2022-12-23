select  
  subq_0.c2 as c0
from 
  (select  
        ref_4.ttt as c0, 
        ref_3.xxxxxxxx as c1, 
        ref_9.xxxxxxxx as c2
      from 
        students3 as ref_0
              right join students as ref_1
              on (((ref_0.ttt LIKE
-- 1113502215
 ref_0.student_id4) 
                    and (ref_1.student_id2 /
-- 76065818
 ref_1.student_id)) 
                  or ((1=1)))
            left join students3 as ref_2
                inner join students3 as ref_3
                on (ref_3.xxxxxxxx OR
-- 126107205
 ref_2.xxxxxxxx)
              left join students3 as ref_4
              on (ref_2.student_id4 =
-- 1307565984
 ref_4.student_id4)
            on (ref_1.student_id >
-- 1682085273
 ref_1.student_id)
          inner join students as ref_5
              right join students as ref_6
              on ((select ttt from students3)
                     MOD
-- 1941690360
 (select ttt from students3)
                    )
            left join students3 as ref_7
              left join students as ref_8
                inner join students3 as ref_9
                on (ref_9.xxxxxxxx <
-- 1789376348
 null)
              on (ref_9.xxxxxxxx is NULL)
            on (((1<>1)) 
                or (ref_8.student_id2 is not NULL))
          on (ref_2.ttt |
-- 1021784812
 ref_0.ttt)
      where EXISTS (
        select  
            ref_10.student_id3 as c0, 
            ref_3.xxxxxxxx as c1
          from 
            students as ref_10
          where (ref_7.ttt LIKE
-- 1144522535
 null) 
            or (ref_7.ttt =
-- 296864819
 ref_5.student_id))) as subq_0
where case when subq_0.c0 >
-- 1111783898
 case when VALUES
-- 1675439379
(
            subq_0.c0) >=
-- 653448036
 subq_0.c0 then subq_0.c0 else subq_0.c0 end
         then subq_0.c1 else subq_0.c1 end
     &&
-- 631704567
 subq_0.c0