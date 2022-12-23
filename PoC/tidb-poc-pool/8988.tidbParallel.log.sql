select  
  ref_0.student_id4 as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2, 
  ref_0.ttt as c3, 
  subq_0.c0 as c4, 
  coalesce(subq_0.c0,
    ref_0.student_id4) as c5, 
  ref_0.student_id4 as c6, 
  case when ref_0.xxxxxxxx is not NULL then ref_0.ttt else ref_0.ttt end
     as c7, 
  ref_0.xxxxxxxx as c8, 
  coalesce(subq_0.c0,
    ref_0.student_id4) as c9, 
  subq_0.c0 as c10, 
  ref_0.student_id4 as c11, 
  subq_0.c0 as c12
from 
  students3 as ref_0
    left join (select  
          ref_3.student_id2 as c0
        from 
          students as ref_1
              left join students3 as ref_2
                  inner join students as ref_3
                  on ((1=1))
                inner join students3 as ref_4
                on ((ref_2.xxxxxxxx is NULL) 
                    or (ref_3.student_id2 >=
-- 2133246419
 ref_3.student_id3))
              on (ref_1.student_id = ref_3.student_id )
            right join students3 as ref_5
              inner join students3 as ref_6
              on (ref_6.student_id4 MOD
-- 408151507
 ref_6.xxxxxxxx)
            on ((ref_1.student_id3 is NULL) 
                or (ref_4.ttt <=
-- 1551167996
 ref_6.xxxxxxxx))
        where VALUES
-- 246801839
(
            ref_2.ttt) ||
-- 1964262198
 ref_5.xxxxxxxx) as subq_0
    on (ref_0.ttt %
-- 1700583178
 ref_0.student_id4)
where case when ref_0.ttt |
-- 1853715932
 ref_0.xxxxxxxx then ref_0.ttt else ref_0.ttt end
     |
-- 1219423562
 case when case when (1=1) then subq_0.c0 else subq_0.c0 end
         is not NULL then case when ref_0.ttt MOD
-- 249390406
 ref_0.ttt then ref_0.ttt else ref_0.ttt end
       else case when ref_0.ttt MOD
-- 249390406
 ref_0.ttt then ref_0.ttt else ref_0.ttt end
       end
    