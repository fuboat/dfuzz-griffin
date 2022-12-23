select  
  subq_0.c0 as c0, 
  subq_0.c2 as c1, 
  subq_0.c0 as c2, 
  subq_0.c0 as c3, 
  case when (EXISTS (
        select  
            subq_0.c1 as c0
          from 
            students3 as ref_6
              inner join students as ref_7
              on (ref_6.student_id4 = ref_7.student_id )
          where subq_0.c0 MOD
-- 419186726
 ref_6.xxxxxxxx)) 
      and ((select xxxxxxxx from students3)
           is NULL) then subq_0.c1 else subq_0.c1 end
     as c4, 
  subq_0.c1 as c5, 
  subq_0.c2 as c6
from 
  (select  
        ref_2.student_id4 as c0, 
        ref_1.student_id4 as c1, 
        ref_1.student_id4 as c2
      from 
        students as ref_0
          inner join students3 as ref_1
            left join students3 as ref_2
              right join students as ref_3
                right join students3 as ref_4
                on (ref_4.ttt =
-- 1875036381
 ref_4.xxxxxxxx)
              on (EXISTS (
                  select  
                      ref_3.student_id as c0, 
                      ref_5.xxxxxxxx as c1, 
                      ref_4.xxxxxxxx as c2, 
                      ref_2.ttt as c3, 
                      ref_4.xxxxxxxx as c4, 
                      ref_2.ttt as c5, 
                      ref_2.student_id4 as c6, 
                      98 as c7, 
                      ref_2.xxxxxxxx as c8, 
                      ref_5.ttt as c9, 
                      ref_2.xxxxxxxx as c10, 
                      ref_5.xxxxxxxx as c11
                    from 
                      students3 as ref_5
                    where ref_5.student_id4 %
-- 133319862
 (select xxxxxxxx from students3)
                        ))
            on (ref_4.ttt AND
-- 737874330
 ref_2.ttt)
          on (ref_0.student_id &
-- 335743980
 ref_4.ttt)
      where ref_0.student_id2 ^
-- 751713665
 ref_3.student_id) as subq_0
where case when nullif((select ttt from students3)
          ,
        (select ttt from students3)
          ) <
-- 721842339
 null then SHA2
-- 110999689
(
      subq_0.c1,
      LEAST
-- 320404103
(
        subq_0.c2,
        null)) else SHA2
-- 110999689
(
      subq_0.c1,
      LEAST
-- 320404103
(
        subq_0.c2,
        null)) end
     /
-- 2120757938
 VALUES
-- 1941110138
(
    subq_0.c1)