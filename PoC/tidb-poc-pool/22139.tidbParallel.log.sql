select  
  ref_4.student_id4 as c0
from 
  (select  
            ref_0.student_id4 as c0, 
            ref_0.student_id4 as c1, 
            ref_0.student_id4 as c2, 
            ref_0.xxxxxxxx as c3, 
            ref_0.student_id4 as c4, 
            ref_0.xxxxxxxx as c5, 
            ref_0.student_id4 as c6, 
            ref_0.xxxxxxxx as c7, 
            ref_0.ttt as c8, 
            ref_0.ttt as c9, 
            ref_0.ttt as c10, 
            ref_0.student_id4 as c11, 
            ref_0.xxxxxxxx as c12
          from 
            students3 as ref_0
          where ref_0.ttt !=
-- 596516649
 ref_0.xxxxxxxx) as subq_0
      right join students3 as ref_1
        left join students3 as ref_2
          inner join students3 as ref_3
            inner join students3 as ref_4
            on (ref_3.student_id4 = ref_4.student_id4 )
          on (ref_4.ttt >
-- 524688209
 ref_4.student_id4)
        on (47 >=
-- 1329132133
 ref_2.student_id4)
      on (((subq_0.c7 !=
-- 336465782
 ref_1.ttt) 
            and (((select ttt from students3)
                   |
-- 2032894977
 ref_3.ttt) 
              and ((ref_3.student_id4 %
-- 412776091
 subq_0.c4) 
                or (ref_4.ttt <
-- 480298490
 subq_0.c4)))) 
          and (subq_0.c5 MOD
-- 1010528946
 ref_3.student_id4))
    inner join (select  
          ref_5.student_id4 as c0, 
          95 as c1, 
          ref_5.student_id4 as c2, 
          ref_5.ttt as c3
        from 
          students3 as ref_5
        where ref_5.ttt <>
-- 1850952926
 ref_5.xxxxxxxx) as subq_1
    on (VALUES
-- 305636989
(
          ref_3.ttt) !=
-- 1804289383
 ref_2.ttt)
where case when subq_0.c12 ^
-- 1931513970
 null then subq_1.c1 else subq_1.c1 end
     is not NULL