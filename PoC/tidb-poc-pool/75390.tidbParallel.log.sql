select  
  (select student_id from students)
     as c0, 
  51 as c1, 
  subq_0.c6 as c2, 
  subq_0.c7 as c3, 
  subq_0.c3 as c4, 
  subq_0.c0 as c5, 
  3 as c6, 
  subq_0.c5 as c7, 
  subq_0.c6 as c8
from 
  (select  
        ref_3.xxxxxxxx as c0, 
        (select student_id2 from students)
           as c1, 
        ref_5.student_id4 as c2, 
        ref_6.xxxxxxxx as c3, 
        ref_2.student_id2 as c4, 
        ref_6.xxxxxxxx as c5, 
        ref_5.student_id4 as c6, 
        ref_5.student_id4 as c7, 
        ref_2.student_id as c8
      from 
        students as ref_0
            right join students3 as ref_1
              inner join students as ref_2
                inner join students3 as ref_3
                on ((ref_3.ttt =
-- 1335939811
 ref_3.xxxxxxxx) 
                    or ((1=1)))
              on (ref_2.student_id3 >
-- 1927495994
 ref_3.ttt)
            on (ref_3.ttt =
-- 774044599
 98)
          inner join students as ref_4
              left join students3 as ref_5
              on (ref_5.student_id4 *
-- 2147469841
 ref_5.xxxxxxxx)
            inner join students3 as ref_6
            on (ref_5.student_id4 &
-- 1411549676
 null)
          on (ref_6.xxxxxxxx MOD
-- 1708302647
 ref_3.xxxxxxxx)
      where (ref_3.student_id4 >=
-- 1309383303
 ref_5.student_id4) 
        or (ref_5.xxxxxxxx %
-- 572660336
 ref_0.student_id2)) as subq_0
where subq_0.c4 LIKE
-- 136495343
 coalesce(case when (((1=1)) 
          or (subq_0.c4 ||
-- 1725138377
 subq_0.c5)) 
        or (subq_0.c7 <=
-- 776532036
 (select xxxxxxxx from students3)
            ) then exp
-- 939509589
(
        subq_0.c1) else exp
-- 939509589
(
        subq_0.c1) end
      ,
    TIMEDIFF
-- 849394218
(
      subq_0.c2,
      nullif(case when null !=
-- 1804289383
 (select ttt from students3)
               then VALUES
-- 1942739003
(
            subq_0.c8) else VALUES
-- 1942739003
(
            subq_0.c8) end
          ,
        (select ttt from students3)
          )))