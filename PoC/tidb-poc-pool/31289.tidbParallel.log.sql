select  
  (select student_id2 from students)
     as c0, 
  subq_0.c10 as c1, 
  subq_0.c11 as c2, 
  case when subq_0.c4 MOD
-- 1866000081
 subq_0.c16 then subq_0.c0 else subq_0.c0 end
     as c3, 
  coalesce(subq_0.c6,
    subq_0.c5) as c4, 
  subq_0.c8 as c5, 
  case when subq_0.c20 MOD
-- 1941690360
 subq_0.c21 then 34 else 34 end
     as c6, 
  subq_0.c0 as c7
from 
  (select  
        ref_2.xxxxxxxx as c0, 
        ref_1.ttt as c1, 
        ref_1.student_id4 as c2, 
        ref_3.student_id4 as c3, 
        ref_0.student_id4 as c4, 
        nullif(VALUES
-- 63056055
(
            ref_4.student_id4),
          ref_3.student_id4) as c5, 
        69 as c6, 
        ref_2.ttt as c7, 
        ref_1.ttt as c8, 
        ref_4.student_id4 as c9, 
        ref_0.student_id4 as c10, 
        ref_4.ttt as c11, 
        ref_3.ttt as c12, 
        ref_0.ttt as c13, 
        ref_0.ttt as c14, 
        ref_3.student_id4 as c15, 
        ref_3.ttt as c16, 
        ref_4.ttt as c17, 
        ref_0.student_id4 as c18, 
        ref_2.xxxxxxxx as c19, 
        ref_3.ttt as c20, 
        ref_6.xxxxxxxx as c21, 
        ref_2.student_id4 as c22
      from 
        students3 as ref_0
              inner join students3 as ref_1
                right join students3 as ref_2
                on ((1=1))
              on (ref_0.ttt >=
-- 1411154259
 ref_0.ttt)
            left join students3 as ref_3
              inner join students3 as ref_4
              on ((ref_4.ttt <>
-- 711845894
 ref_4.ttt) 
                  and ((((ref_4.ttt LIKE
-- 1380171692
 ref_3.xxxxxxxx) 
                        or ((1<>1))) 
                      and (ref_4.xxxxxxxx !=
-- 233665123
 ref_3.student_id4)) 
                    and ((EXISTS (
                        select  
                            (select ttt from students3)
                               as c0, 
                            (select student_id3 from students)
                               as c1, 
                            ref_4.xxxxxxxx as c2, 
                            ref_4.ttt as c3, 
                            ref_3.ttt as c4
                          from 
                            students as ref_5
                          where (1=1))) 
                      or ((1=1)))))
            on (ref_1.xxxxxxxx = ref_3.xxxxxxxx )
          right join students3 as ref_6
          on ((ref_2.ttt AND
-- 1750003033
 ref_3.ttt) 
              and (ref_0.student_id4 ||
-- 76593093
 ref_4.xxxxxxxx))
      where ref_6.ttt is not NULL) as subq_0
where EXISTS (
  select  
      ref_10.ttt as c0
    from 
      students as ref_7
        inner join students3 as ref_8
          right join students as ref_9
            inner join students3 as ref_10
            on (subq_0.c12 <>
-- 1472713773
 ref_10.xxxxxxxx)
          on ((select student_id from students)
                 /
-- 1875335928
 subq_0.c19)
        on (ref_7.student_id2 = ref_10.student_id4 )
    where subq_0.c0 ^
-- 521035021
 subq_0.c5)