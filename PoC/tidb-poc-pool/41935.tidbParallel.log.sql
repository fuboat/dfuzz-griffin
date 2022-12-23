select  
  subq_0.c2 as c0, 
  subq_0.c1 as c1, 
  case when ((select ttt from students3)
           /
-- 1988967060
 case when subq_0.c4 %
-- 650376838
 subq_0.c10 then subq_0.c4 else subq_0.c4 end
          ) 
      or (subq_0.c8 ^
-- 527281209
 subq_0.c9) then subq_0.c10 else subq_0.c10 end
     as c2, 
  subq_0.c2 as c3, 
  subq_0.c4 as c4, 
  case when subq_0.c4 LIKE
-- 204393169
 subq_0.c0 then subq_0.c10 else subq_0.c10 end
     as c5, 
  subq_0.c6 as c6, 
  case when subq_0.c4 OR
-- 1125670350
 subq_0.c4 then subq_0.c5 else subq_0.c5 end
     as c7, 
  subq_0.c2 as c8, 
  subq_0.c10 as c9, 
  subq_0.c10 as c10, 
  subq_0.c10 as c11, 
  subq_0.c10 as c12, 
  subq_0.c2 as c13, 
  subq_0.c6 as c14, 
  (select student_id2 from students)
     as c15, 
  (select ttt from students3)
     as c16, 
  subq_0.c3 as c17
from 
  (select  
        ref_1.xxxxxxxx as c0, 
        ref_0.xxxxxxxx as c1, 
        ref_3.xxxxxxxx as c2, 
        ref_3.ttt as c3, 
        ref_1.student_id4 as c4, 
        MD5
-- 1959158547
(
          ref_3.xxxxxxxx) as c5, 
        ref_3.xxxxxxxx as c6, 
        ref_4.xxxxxxxx as c7, 
        ref_1.ttt as c8, 
        ref_3.ttt as c9, 
        ref_4.student_id4 as c10, 
        ref_0.ttt as c11, 
        ref_1.xxxxxxxx as c12
      from 
        students3 as ref_0
              inner join students3 as ref_1
              on (((EXISTS (
                      select  
                          ref_0.ttt as c0, 
                          (select student_id3 from students)
                             as c1, 
                          41 as c2, 
                          ref_1.student_id4 as c3, 
                          ref_1.xxxxxxxx as c4, 
                          ref_2.ttt as c5, 
                          ref_2.student_id4 as c6, 
                          56 as c7, 
                          ref_0.student_id4 as c8, 
                          ref_2.student_id4 as c9, 
                          ref_2.ttt as c10, 
                          ref_2.student_id4 as c11, 
                          ref_1.xxxxxxxx as c12, 
                          ref_1.student_id4 as c13
                        from 
                          students3 as ref_2
                        where ref_2.xxxxxxxx |
-- 1201145489
 ref_2.ttt)) 
                    and (ref_1.student_id4 /
-- 1108400044
 (select xxxxxxxx from students3)
                        )) 
                  or ((ref_1.ttt >
-- 1827462271
 ref_0.xxxxxxxx) 
                    or (ref_0.xxxxxxxx >
-- 1340051498
 ref_1.student_id4)))
            inner join students3 as ref_3
            on ((ref_3.student_id4 /
-- 1108400044
 ref_3.xxxxxxxx) 
                or (ref_0.ttt >
-- 1406067367
 ref_3.ttt))
          left join students3 as ref_4
          on (ref_1.xxxxxxxx = ref_4.xxxxxxxx )
      where (1=1)) as subq_0
where VALUES
-- 523619435
(
    subq_0.c4) <>
-- 177459948
 FORMAT
-- 258106321
(
    subq_0.c9,
    subq_0.c10)