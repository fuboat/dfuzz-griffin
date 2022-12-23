select  
  subq_0.c0 as c0, 
  76 as c1, 
  subq_0.c0 as c2, 
  subq_0.c0 as c3, 
  subq_0.c0 as c4, 
  (select student_id2 from students)
     as c5, 
  subq_0.c0 as c6, 
  subq_0.c0 as c7
from 
  (select  
        (select student_id2 from students)
           as c0
      from 
        students as ref_0
          inner join students3 as ref_1
          on (ref_0.student_id3 = ref_1.student_id4 )
      where ref_1.ttt !=
-- 1804289383
 ref_1.ttt) as subq_0
where EXISTS (
  select  
      ref_3.student_id3 as c0, 
      ref_4.student_id2 as c1
    from 
      (select  
              subq_0.c0 as c0, 
              ref_2.xxxxxxxx as c1, 
              ref_2.ttt as c2, 
              ref_2.xxxxxxxx as c3, 
              subq_0.c0 as c4
            from 
              students3 as ref_2
            where ref_2.ttt <
-- 601385644
 ref_2.xxxxxxxx) as subq_1
        inner join students as ref_3
              inner join students as ref_4
              on (ref_3.student_id3 = ref_4.student_id )
            inner join students as ref_5
                inner join students3 as ref_6
                on ((((ref_5.student_id3 is NULL) 
                        and (ref_5.student_id >=
-- 150517567
 ref_6.xxxxxxxx)) 
                      and (ref_6.xxxxxxxx >=
-- 1034514500
 ref_6.ttt)) 
                    or ((1<>1)))
              inner join students as ref_7
              on (ref_6.ttt /
-- 771151432
 ref_6.ttt)
            on (ref_6.xxxxxxxx >=
-- 767066249
 ref_3.student_id2)
          left join students3 as ref_8
          on (ref_8.xxxxxxxx >
-- 1737518944
 ref_8.xxxxxxxx)
        on ((subq_1.c3 MOD
-- 1297893529
 subq_1.c0) 
            and (subq_1.c1 %
-- 1100661313
 subq_1.c1))
    where (VALUES
-- 1942739003
(
          ref_4.student_id) &
-- 317097467
 ref_8.xxxxxxxx) 
      and (((1<>1)) 
        or ((ref_6.xxxxxxxx &&
-- 160051528
 subq_1.c3) 
          and (subq_1.c1 &&
-- 160051528
 ref_8.xxxxxxxx))))